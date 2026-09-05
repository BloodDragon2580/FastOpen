-- FastOpen expansion data: Mists of Pandaria
-- Split from the former monolithic settings/data.lua.

local assert = _G.assert
local ipairs = _G.ipairs
local LibStub = _G.LibStub; assert(LibStub ~= nil, "LibStub")

local ADDON, P = ...
local FastOpen = LibStub("AceAddon-3.0"):GetAddon(ADDON)
assert(FastOpen.RegisterExpansionData ~= nil, "RegisterExpansionData")

local PRI_OPEN = P.PRI_OPEN; assert(PRI_OPEN ~= nil, "PRI_OPEN")
local PRI_REP = P.PRI_REP; assert(PRI_REP ~= nil, "PRI_REP")
local PRI_REST = P.PRI_REST; assert(PRI_REST ~= nil, "PRI_REST")
local PRI_TOKEN = P.PRI_TOKEN; assert(PRI_TOKEN ~= nil, "PRI_TOKEN")

local TIMELESS_ISLE1 = P.TIMELESS_ISLE1; assert(TIMELESS_ISLE1 ~= nil, "TIMELESS_ISLE1")
local TIMELESS_ISLE2 = P.TIMELESS_ISLE2; assert(TIMELESS_ISLE2 ~= nil, "TIMELESS_ISLE2")

local items = {}
local spellByName = {}
local recipes = {}
local disenchantItems = {}
local questRequirements = {}
local instaWQ = {}

local function AddItems(ids, count, priority, zones, maps, aura)
  for _, itemID in ipairs(ids) do
    items[itemID] = {{count or 1, priority or PRI_OPEN}, zones, maps, aura}
  end
end


-- Spell-name detected items.
spellByName[99726] = {{1, PRI_OPEN}, nil, nil}
for _, itemID in ipairs({94223, 94225, 94226, 94227}) do
  spellByName[itemID] = {{1, PRI_REP}, nil, nil}
end

-- Tooltip/recipe pattern items.
recipes[104013] = {{1, PRI_TOKEN}, 3, nil, nil}
recipes[82800] = {{1, PRI_OPEN}, 1, nil, nil}
recipes[100865] = {{1, PRI_OPEN}, "(.+:).*", nil, nil}
recipes[100863] = {{1, PRI_OPEN}, "(.+:).*", nil, nil}
recipes[104165] = {{1, PRI_OPEN}, 3, nil, nil}

-- MoP materials, caches and pet supplies.
AddItems({
  78890, 78891, 89125, 91085, 91086, 93146, 93147, 93148, 93149, 94207, 98095, 98134,
  98546,
}, 1, PRI_OPEN)
AddItems({
  72162,
}, 5, PRI_OPEN)
AddItems({
  89112,
}, 10, PRI_REST)
AddItems({
  97512, 97546, 97619, 97620, 97621, 97622, 97623,
}, 10, PRI_OPEN)

items[103641] = {{1, PRI_REST}, nil, {[TIMELESS_ISLE1] = true, [TIMELESS_ISLE2] = true}, 147055}
items[103642] = {{1, PRI_REST}, nil, {[TIMELESS_ISLE1] = true, [TIMELESS_ISLE2] = true}, 147226}
items[103643] = {{1, PRI_REST}, nil, {[TIMELESS_ISLE1] = true, [TIMELESS_ISLE2] = true}, 147476}
items[104287] = {{1, PRI_REST}, nil, {[TIMELESS_ISLE1] = true, [TIMELESS_ISLE2] = true}, 148521}

-- Pandaria Remix (10.2.7): threads, spools and prismatic gems.
AddItems({
  210984, 210985, 210987, 210989, 210982, 210986, 210983, 217722, 219258, 219259, 219261, 219256,
  219260, 219257, 219262, 219263, 219264, 219273, 219266, 219267, 219271, 219272, 219265, 219270,
  219268, 219269, 219274, 219275, 219280, 219277, 219276, 219279, 219281, 219278, 219282, 226145,
  226144, 226143, 226142,
}, 1, PRI_OPEN)
AddItems({
  210714, 211109, 210681, 210715, 210717, 210716, 220367, 220371, 216644, 216642, 216641, 216643,
  220368, 216640, 220372, 216639, 211123, 211125, 210718, 211107, 220370, 211106, 220374, 211124,
}, 3, PRI_OPEN)
AddItems({
  223907, 223906, 223904, 223905,
}, 1, PRI_OPEN)

FastOpen:RegisterExpansionData({
  items = items,
  spellByName = spellByName,
  recipes = recipes,
  disenchantItems = disenchantItems,
  questRequirements = questRequirements,
  instaWQ = instaWQ,
})
