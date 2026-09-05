-- FastOpen expansion data: The War Within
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


-- Weekly Algari profession treatises.
questRequirements[222548] = 83730
questRequirements[222554] = 83726
questRequirements[222552] = 83729
questRequirements[222546] = 83725
questRequirements[222553] = 83733
questRequirements[222547] = 83735
questRequirements[222621] = 83728
questRequirements[222550] = 83727
questRequirements[222649] = 83734
questRequirements[222551] = 83731
questRequirements[222549] = 83732

for _, itemID in ipairs({224982,225617,225621,225625,225629,225633,228802,228806,228810,
                         228814,228818,232981,244901,237592,237588,237596,237584,237600}) do
  spellByName[itemID] = {{1, PRI_REP}, nil, nil}
end
spellByName[233071] = {{1, PRI_OPEN}, nil, nil}

AddItems({
  221268, 221373, 220767, 221375, 220773, 220776, 225902, 218129, 228984, 225898, 229353, 225900,
  225908, 225905, 225904, 225903, 228582, 225901, 225906, 225907, 225897, 225249, 231153, 231270,
  231154, 231269, 231264, 231267, 235531, 233555, 1239571,
}, 1, PRI_OPEN)
AddItems({
  211297, 230905, 231757,
}, 2, PRI_OPEN)
AddItems({
  217707,
}, 5, PRI_OPEN)
AddItems({
  229899, 236096, 245653,
}, 100, PRI_OPEN)

items[222597] = {{1, PRI_OPEN}, nil, nil, 454931}
items[222598] = {{1, PRI_OPEN}, nil, nil, 454932}
items[222599] = {{1, PRI_OPEN}, nil, nil, 454933}
items[222600] = {{1, PRI_OPEN}, nil, nil, 454934}
items[222601] = {{1, PRI_OPEN}, nil, nil, 454935}
items[222602] = {{1, PRI_OPEN}, nil, nil, 454936}
items[222603] = {{1, PRI_OPEN}, nil, nil, 454937}
items[222604] = {{1, PRI_OPEN}, nil, nil, 454938}
items[222605] = {{1, PRI_OPEN}, nil, nil, 454939}
items[222606] = {{1, PRI_OPEN}, nil, nil, 454940}
items[222607] = {{1, PRI_OPEN}, nil, nil, 454941}
items[222608] = {{1, PRI_OPEN}, nil, nil, 454942}

FastOpen:RegisterExpansionData({
  items = items,
  spellByName = spellByName,
  recipes = recipes,
  disenchantItems = disenchantItems,
  questRequirements = questRequirements,
  instaWQ = instaWQ,
})
