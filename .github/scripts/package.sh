#!/usr/bin/env bash
# Checks the addon folder, then zips it to dist/ceramicwhite_Guides_RXP.zip with the folder as the zip's top level,
# so the zip can be unpacked straight into Interface/AddOns. CI runs this; run it locally the same way.
set -euo pipefail
cd "$(dirname "$0")/../.."

ADDON=ceramicwhite_Guides_RXP
LUA=${LUA:-lua5.1}   # the WoW client runs Lua 5.1; LUA=luajit works for a local run
toc="$ADDON/$ADDON.toc"

fail() { echo "package.sh: $*" >&2; exit 1; }

[ -f "$toc" ] || fail "missing $toc (the TOC name must match the folder name)"
grep -q '^## Interface: 16001' "$toc" || fail "$toc is not '## Interface: 16001' (WoW Forever 1.60.1)"
grep -q '^## Dependencies: RXPGuides' "$toc" || fail "$toc does not depend on RXPGuides"

# Every file the TOC lists must exist, and every .lua file in the folder must be listed (a guide left out would never load).
listed=$(grep -v -e '^#' -e '^[[:space:]]*$' "$toc" | tr -d '\r')
for f in $listed; do [ -f "$ADDON/$f" ] || fail "the TOC lists $f but the file is missing"; done
for f in "$ADDON"/*.lua; do
  name=$(basename "$f")
  grep -qx "$name" <<<"$listed" || fail "$name is not listed in the TOC"
  "$LUA" -e "assert(loadfile('$f'))" || fail "$name does not load as Lua 5.1"
  echo "ok  $name"
done

"$LUA" tests/prices.lua || fail "tests/prices.lua failed (the Auctionator price hook)"

rm -rf dist && mkdir dist
zip -r -X -q "dist/$ADDON.zip" "$ADDON" -x '*.DS_Store'
if unzip -Z1 "dist/$ADDON.zip" | grep -qv "^$ADDON/"; then fail "the zip has files outside $ADDON/"; fi
unzip -l "dist/$ADDON.zip"
