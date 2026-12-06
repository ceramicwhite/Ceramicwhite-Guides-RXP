-- Runs Prices.lua against a fake client: lua5.1 tests/prices.lua (from the repo root; package.sh runs it).
local DIR = "ceramicwhite_Guides_RXP/"

-- fake WoW: one FontString method table shared by every FontString, and a post-hook like hooksecurefunc
local Methods, setCalls = {}, 0
function Methods.SetText(self, t) setCalls = setCalls + 1; self.text = t end
local function newFontString() return setmetatable({}, { __index = Methods }) end
function CreateFrame() return { CreateFontString = newFontString } end
function hooksecurefunc(tbl, name, fn)
  local orig = tbl[name]
  tbl[name] = function(...) local r = orig(...); fn(...); return r end
end

local function show(text) local fs = newFontString(); fs:SetText(text); return fs.text end
local function eq(got, want) if got ~= want then error(("expected %q, got %q"):format(want, tostring(got)), 2) end end

dofile(DIR .. "Prices.lua")
local C, R = "|cff9fdf9f", "|r"

-- without Auctionator the markers vanish and nothing else changes
eq(show("Obtain the Bracers|Hcwp:16714:1|h|h: Stratholme"), "Obtain the Bracers: Stratholme")
eq(show("|Hcwt:11371*3,14342*3|h|h"), "")
eq(show("plain |cff00ff00text|r"), "plain |cff00ff00text|r")
setCalls = 0; eq(show("plain"), "plain"); eq(setCalls, 1)
local fs = newFontString(); fs:SetText(nil); eq(fs.text, nil)

-- with Auctionator
local prices, ages = { [100] = 250000, [200] = 15000, [300] = 99, [400] = 150, [500] = 12345600 }, { [200] = 3, [100] = 1 }
Auctionator = { API = { v1 = {
  GetAuctionPriceByItemID = function(caller, id) assert(caller == "ceramicwhite_Guides_RXP"); return prices[id] end,
  GetAuctionAgeByItemID = function(caller, id) assert(caller == "ceramicwhite_Guides_RXP"); return ages[id] end,
} } }
eq(show("X|Hcwp:100:1|h|h: y"), "X: " .. C .. "AH 25g" .. R .. ": y")                   -- one item, the age of 1 day is not shown
eq(show("X|Hcwp:200:3|h|h"), "X: " .. C .. "AH 1g 50s each, 3d old" .. R)               -- several: price each, old scan
eq(show("X|Hcwp:300:1|h|h"), "X: " .. C .. "AH 99c" .. R)
eq(show("X|Hcwp:400:1|h|h"), "X: " .. C .. "AH 1s 50c" .. R)
eq(show("X|Hcwp:500:1|h|h"), "X: " .. C .. "AH 1234g 56s" .. R)
eq(show("X|Hcwp:999:1|h|h"), "X: |cff9d9d9dno AH price|r")
eq(show("|Hcwt:200*3,100*1|h|h"), C .. "Total on the AH: 29g 50s" .. R)                   -- 3 x 1g 50s + 25g
eq(show("|Hcwt:200*3,999*2|h|h"), C .. "Total on the AH: 4g 50s, 1 without a price" .. R)
eq(show("|Hcwt:999*2,998*1|h|h"), C .. "Total on the AH: no prices yet" .. R)
eq(show("A|Hcwp:100:1|h|h B|Hcwp:200:2|h|h"), "A: " .. C .. "AH 25g" .. R .. " B: " .. C .. "AH 1g 50s each, 3d old" .. R)
setCalls = 0; show("X|Hcwp:100:1|h|h"); eq(setCalls, 2)                                  -- the original call and the replaced text, no loop

-- a broken Auctionator never breaks the text
Auctionator.API.v1.GetAuctionPriceByItemID = function() error("boom") end
eq(show("X|Hcwp:100:1|h|h"), "X: |cff9d9d9dno AH price|r")
Auctionator.API.v1.GetAuctionPriceByItemID = nil
eq(show("X|Hcwp:100:1|h|h"), "X")

-- every marker in the real guides is well formed: it turns into text without leaving a link behind
Auctionator.API.v1.GetAuctionPriceByItemID = function() return 12345600 end
local guides = {}
RXPGuides = { RegisterGuide = function(text) guides[#guides + 1] = text end }
dofile(DIR .. "Tier05DungeonSet2.lua")
local n = 0
for _, text in ipairs(guides) do
  for marker in text:gmatch("|Hcw[^|]*|h|h") do
    n = n + 1
    local out = show("x" .. marker)
    assert(not out:find("|H", 1, true) and out ~= "x", "marker did not turn into text: " .. marker)
  end
  assert(not text:gsub("|Hcw[pt]:[%d:%*,]+|h|h", ""):find("|Hcw", 1, true), "a marker is malformed")
end
assert(n > 0, "the guides have no price markers")
print(("prices ok: %d markers in %d guides"):format(n, #guides))
