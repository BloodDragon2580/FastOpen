-- FastOpen expansion data: Legion
-- Split from the former monolithic settings/data.lua.

local assert = _G.assert
local ipairs = _G.ipairs
local pairs = _G.pairs
local LibStub = _G.LibStub; assert(LibStub ~= nil, "LibStub")

local ADDON, P = ...
local FastOpen = LibStub("AceAddon-3.0"):GetAddon(ADDON)
assert(FastOpen.RegisterExpansionData ~= nil, "RegisterExpansionData")

local PRI_OPEN = P.PRI_OPEN; assert(PRI_OPEN ~= nil, "PRI_OPEN")
local PRI_REP = P.PRI_REP; assert(PRI_REP ~= nil, "PRI_REP")
local PRI_REST = P.PRI_REST; assert(PRI_REST ~= nil, "PRI_REST")
local PRI_TOKEN = P.PRI_TOKEN; assert(PRI_TOKEN ~= nil, "PRI_TOKEN")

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


instaWQ[221602] = 140038 -- Might of Dalaran
instaWQ[221587] = 140155 -- Vanguard of the Silver Hand
instaWQ[221561] = 140158 -- Rift Cannon

for _, itemID in ipairs({
  137908,143733,143734,141655,137010,140401,140236,140240,140242,140239,140526,141028
}) do
  spellByName[itemID] = {{1, PRI_OPEN}, nil, nil}
end
spellByName[147837] = {{1, PRI_TOKEN}, nil, nil}

recipes[153135] = {{1, PRI_TOKEN}, 4, nil, nil}
recipes[153143] = {{1, PRI_TOKEN}, 4, nil, nil}
recipes[152741] = {{1, PRI_TOKEN}, 4, nil, nil}
recipes[153151] = {{1, PRI_TOKEN}, 4, nil, nil}
recipes[139879] = {{1, PRI_OPEN}, 3, nil, nil}
recipes[140744] = {{1, PRI_REST}, "(.+:).*", nil, nil}
recipes[138797] = {{1, PRI_REST}, "(.+:).*", nil, nil}
recipes[141064] = {{1, PRI_OPEN}, "(.+:).*", nil, nil}
recipes[138883] = {{1, PRI_REST}, 4, nil, nil}
recipes[151638] = {{1, PRI_OPEN}, 3, nil, nil}
recipes[146748] = {{1, PRI_OPEN}, 3, nil, nil}

local legionReputationRecipes = {
  [152958] = 2165, [152955] = 2165,
  [152959] = 2170, [152961] = 2170,
  [141340] = 1900, [141989] = 1900,
  [139021] = 1883, [141988] = 1883,
  [139024] = 1828, [141990] = 1828,
  [146949] = 2045, [147727] = 2045,
  [139026] = 1859, [141992] = 1859,
  [139020] = 1948, [141987] = 1948,
  [141342] = 1894, [141991] = 1894,
}
for itemID, factionID in pairs(legionReputationRecipes) do
  recipes[itemID] = {{1, PRI_REP}, 1, nil, nil, factionID}
end

AddItems({
  146328, 154879, 136269, 136412, 136806, 137207, 137208, 139010, 139011, 139017, 139018, 139019,
  139027, 139786, 140260, 140326, 140327, 140328, 140329, 140450, 140451, 141870, 142156, 142447,
  143748, 147416, 147418, 147729, 150737, 152998,
}, 1, PRI_OPEN)
AddItems({
  141071, 153113,
}, 1, PRI_REP)
AddItems({
  138410, 139028, 139177, 139419, 139428, 139591, 139670, 140156, 140448, 140749, 140760, 140922,
  140924, 140925, 140926, 140927, 140928, 140929, 140932, 140933, 142363, 143605, 143849, 143850,
  143852, 147348, 147349, 147350, 147351, 147384, 147860, 151842, 151843, 151844, 152095, 152096,
  152097, 153114,
}, 1, PRI_REST)
AddItems({
  136342,
}, 100, PRI_OPEN)
AddItems({
  140767,
}, 5, PRI_REST)
AddItems({
  146757, 151653,
}, 10, PRI_OPEN)
items[140397] = {{1, PRI_OPEN}, nil, nil, 223670}
items[140439] = {{1, PRI_OPEN}, nil, nil, 223722}
items[153113] = {{1, PRI_REP}, nil, {[1135]=true,[1170]=true,[1171]=true}, nil}

FastOpen:RegisterExpansionData({
  items = items,
  spellByName = spellByName,
  recipes = recipes,
  disenchantItems = disenchantItems,
  questRequirements = questRequirements,
  instaWQ = instaWQ,
})
