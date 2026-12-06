-- Auctionator prices next to items in the guides, when Auctionator is installed.
-- A guide marks an item with an invisible marker: |Hcwp:ITEMID:QUANTITY|h|h for one item, and
-- |Hcwt:ITEMID*QUANTITY,ITEMID*QUANTITY|h|h for a total. Without Auctionator a marker turns into nothing.
-- Why a hook: RestedXP reads a guide once, when the addon loads, and Auctionator only builds its price data at
-- PLAYER_LOGIN, so a price cannot be written into the guide text. RestedXP draws every line with FontString:SetText, so
-- the markers are turned into prices there, with the prices of that moment. The hook only touches text with a marker.
local ADDON = "ceramicwhite_Guides_RXP"
local COLOR = "|cff9fdf9f"
local GRAY = "|cff9d9d9d"

-- Returns: price in copper or nil, whether Auctionator is there, days since the item was last seen on the AH or nil
local function ahPrice(id)
  local api = Auctionator and Auctionator.API and Auctionator.API.v1
  if not (api and api.GetAuctionPriceByItemID) then return nil, false end
  local ok, price = pcall(api.GetAuctionPriceByItemID, ADDON, id)
  if not (ok and type(price) == "number" and price > 0) then return nil, true end
  local okAge, age = false, nil
  if api.GetAuctionAgeByItemID then okAge, age = pcall(api.GetAuctionAgeByItemID, ADDON, id) end
  return price, true, okAge and type(age) == "number" and age or nil
end

local function money(copper)
  local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
  if g > 0 then return s > 0 and ("%dg %ds"):format(g, s) or ("%dg"):format(g) end
  if s > 0 then return c > 0 and ("%ds %dc"):format(s, c) or ("%ds"):format(s) end
  return ("%dc"):format(c)
end

local function itemText(id, qty)
  local price, hasAH, age = ahPrice(tonumber(id))
  if not hasAH then return "" end
  if not price then return ": " .. GRAY .. "no AH price|r" end
  local text = "AH " .. money(price) .. (tonumber(qty) > 1 and " each" or "")
  if age and age >= 2 then text = text .. (", %dd old"):format(age) end
  return ": " .. COLOR .. text .. "|r"
end

local function totalText(list)
  local sum, missing, any = 0, 0, false
  for id, qty in list:gmatch("(%d+)%*(%d+)") do
    local price, hasAH = ahPrice(tonumber(id))
    if not hasAH then return "" end
    any = true
    if price then sum = sum + price * tonumber(qty) else missing = missing + 1 end
  end
  if not any then return "" end
  local text = "no prices yet"
  if sum > 0 then text = money(sum) .. (missing > 0 and (", %d without a price"):format(missing) or "") end
  return COLOR .. "Total on the AH: " .. text .. "|r"
end

local function expand(text)
  text = text:gsub("|Hcwp:(%d+):(%d+)|h|h", itemText)
  text = text:gsub("|Hcwt:([%d%*,]+)|h|h", totalText)
  return text
end

local busy
local function install()
  local fontString = CreateFrame("Frame"):CreateFontString()
  hooksecurefunc(getmetatable(fontString).__index, "SetText", function(self, text)
    if busy or type(text) ~= "string" or not text:find("|Hcw", 1, true) then return end
    busy = true
    local ok, result = pcall(expand, text)
    pcall(self.SetText, self, ok and result or (text:gsub("|Hcw%a:[^|]*|h|h", "")))
    busy = false
  end)
end
-- If the hook cannot be set the markers show as nothing and the guides work as before
pcall(install)
