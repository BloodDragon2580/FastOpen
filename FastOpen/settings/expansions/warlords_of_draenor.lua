-- FastOpen expansion data: Warlords of Draenor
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

local SALVAGE_YARD = P.SALVAGE_YARD; assert(SALVAGE_YARD ~= nil, "SALVAGE_YARD")
local MINE_HORDE = P.MINE_HORDE; assert(MINE_HORDE ~= nil, "MINE_HORDE")
local MINE_ALLIANCE = P.MINE_ALLIANCE; assert(MINE_ALLIANCE ~= nil, "MINE_ALLIANCE")
local SHIPYARD_HORDE = P.SHIPYARD_HORDE; assert(SHIPYARD_HORDE ~= nil, "SHIPYARD_HORDE")
local SHIPYARD_ALLIANCE = P.SHIPYARD_ALLIANCE; assert(SHIPYARD_ALLIANCE ~= nil, "SHIPYARD_ALLIANCE")
local FROSTWALL1 = P.FROSTWALL1; local FROSTWALL2 = P.FROSTWALL2
local FROSTWALL3 = P.FROSTWALL3; local FROSTWALL4 = P.FROSTWALL4
local LUNARFALL1 = P.LUNARFALL1; local LUNARFALL2 = P.LUNARFALL2
local LUNARFALL3 = P.LUNARFALL3; local LUNARFALL4 = P.LUNARFALL4
local FROSTFIRE_RIDGE1 = P.FROSTFIRE_RIDGE1; local FROSTFIRE_RIDGE2 = P.FROSTFIRE_RIDGE2
local FROSTFIRE_RIDGE3 = P.FROSTFIRE_RIDGE3; local FROSTFIRE_RIDGE4 = P.FROSTFIRE_RIDGE4
local FROSTFIRE_RIDGE5 = P.FROSTFIRE_RIDGE5; local FROSTFIRE_RIDGE6 = P.FROSTFIRE_RIDGE6
local FROSTFIRE_RIDGE7 = P.FROSTFIRE_RIDGE7; local FROSTFIRE_RIDGE8 = P.FROSTFIRE_RIDGE8
local FROSTFIRE_RIDGE9 = P.FROSTFIRE_RIDGE9
local SHADOWMOON_VALLEY1 = P.SHADOWMOON_VALLEY1
local SHADOWMOON_VALLEY3 = P.SHADOWMOON_VALLEY3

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
for _, itemID in ipairs({113355, 112023, 114171, 113271, 128316}) do
  spellByName[itemID] = {{1, PRI_OPEN}, nil, nil}
end
spellByName[114116] = {{1, PRI_REST}, {SALVAGE_YARD}, {
  [FROSTWALL1]=true,[FROSTWALL2]=true,[FROSTWALL3]=true,[FROSTWALL4]=true,
  [LUNARFALL1]=true,[LUNARFALL2]=true,[LUNARFALL3]=true,[LUNARFALL4]=true,
}}
spellByName[116158] = {{1, PRI_REST}, nil, {
  [FROSTWALL1]=true,[FROSTWALL2]=true,[FROSTWALL3]=true,[FROSTWALL4]=true,
  [LUNARFALL1]=true,[LUNARFALL2]=true,[LUNARFALL3]=true,[LUNARFALL4]=true,
}}

-- Tooltip/recipe pattern items.
recipes[127799] = {{1, PRI_TOKEN}, 4, nil, nil}
recipes[122219] = {{1, PRI_OPEN}, "(.+:).*", nil, nil}
recipes[122594] = {{1, PRI_OPEN}, "(.+:).*", nil, {
  [FROSTWALL1]=true,[FROSTWALL2]=true,[FROSTWALL3]=true,[FROSTWALL4]=true,
  [LUNARFALL1]=true,[LUNARFALL2]=true,[LUNARFALL3]=true,[LUNARFALL4]=true,
}}
recipes[118592] = {{2, PRI_OPEN}, "(.+:).*", nil, nil}
recipes[128440] = {{1, PRI_OPEN}, "(.+:).*", nil, nil}
recipes[111972] = {{1, PRI_OPEN}, 2, nil, nil}
recipes[128315] = {{1, PRI_REST}, 2, nil, nil}
recipes[127751] = {{1, PRI_OPEN}, 3, nil, nil}
recipes[118427] = {{1, PRI_OPEN}, 3, nil, nil}
recipes[127413] = {{1, PRI_OPEN}, 3, nil, nil}

-- Draenor materials and conversion items.
AddItems({
  108294, 108295, 108296, 108297, 108298, 108299, 108300, 108301, 108302, 108303, 108304, 108305,
  108306, 108307, 108308, 108309, 108318, 108319, 108320, 108321, 108322, 108323, 108324, 108325,
  108326, 108327, 108328, 108329, 108330, 108331, 108332, 108333, 108334, 108335, 108336, 108337,
  108338, 108339, 108340, 108341, 108342, 108343, 108344, 108345, 108346, 108347, 108348, 108349,
  108350, 108351, 108352, 108353, 108354, 108355, 108356, 108357, 108358, 108359, 108360, 108361,
  108362, 108363, 108364, 108365, 108391,
}, 10, PRI_OPEN)
AddItems({
  109624, 109625, 109626, 109627, 109628, 109629, 109991, 109992, 110610, 112158, 112177, 112178,
  112179, 112180, 112181, 112182, 112183, 112184, 112185, 115504,
}, 10, PRI_OPEN)
AddItems({
  109558, 109586, 111349, 111350, 111351, 111356, 111364, 111387, 111921, 111922, 111923, 112087,
  113992, 114002, 115356, 115357, 115358, 115359, 115981, 118267, 118697, 120301, 120302, 120321,
  122514, 122535, 122599, 122605, 128225, 128294, 128446, 128488, 128490, 128980, 128314, 118727,
  118728, 118729, 118730, 118731, 118732,
}, 1, PRI_OPEN)
AddItems({
  110508,
}, 1, PRI_REST)
AddItems({
  115510,
}, 300, PRI_OPEN)

-- Draenor fish conversion stacks.
AddItems({
  111589, 111595, 111601, 111650, 111669, 111676, 111651, 111668, 111675, 111652, 111667, 111674,
  111656, 111666, 111673, 111658, 111665, 111672, 111659, 111664, 111671, 111662, 111663, 111670,
}, 5, PRI_OPEN)

items[118897] = {{1, PRI_REST}, {MINE_HORDE, MINE_ALLIANCE}, nil, 176049}
items[118903] = {{1, PRI_REST}, {MINE_HORDE, MINE_ALLIANCE}, nil, 176061}
items[128373] = {{1, PRI_OPEN}, {SHIPYARD_HORDE, SHIPYARD_ALLIANCE}, {
  [FROSTFIRE_RIDGE1]=true,[FROSTFIRE_RIDGE2]=true,[FROSTFIRE_RIDGE3]=true,
  [FROSTFIRE_RIDGE4]=true,[FROSTFIRE_RIDGE5]=true,[FROSTFIRE_RIDGE6]=true,
  [FROSTFIRE_RIDGE7]=true,[FROSTFIRE_RIDGE8]=true,[FROSTFIRE_RIDGE9]=true,
  [SHADOWMOON_VALLEY1]=true,[SHADOWMOON_VALLEY3]=true,
}, nil}

FastOpen:RegisterExpansionData({
  items = items,
  spellByName = spellByName,
  recipes = recipes,
  disenchantItems = disenchantItems,
  questRequirements = questRequirements,
  instaWQ = instaWQ,
})
