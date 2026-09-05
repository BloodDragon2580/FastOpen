-- FastOpen expansion data: Dragonflight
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

local VALDRAKKEN = P.VALDRAKKEN; assert(VALDRAKKEN ~= nil, "VALDRAKKEN")
local ISKAARA = P.ISKAARA; assert(ISKAARA ~= nil, "ISKAARA")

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


-- Spell-name detected consumables / tokens.
for _, itemID in ipairs({
  198614,202091,202092,202093,202094,201781,198790,201779,201782,201783,202670,
  205250,205991,205342,205254,211374,213389
}) do
  spellByName[itemID] = {{1, PRI_OPEN}, nil, nil}
end
for _, itemID in ipairs({
  201705,197124,196591,196592,196593,196594,196595,204573,202621,202624,202627,
  202631,202634,208951,210757,207473,207469,207481,207477,207465,210871,
  217335,217316,217320,217328,217324,210324
}) do
  spellByName[itemID] = {{1, PRI_REP}, nil, nil}
end
-- Loamm restriction in the old file referenced an undefined LOAMM local.
-- Keep the valid map restriction without the broken sub-zone reference.
spellByName[205982] = {{1, PRI_OPEN}, nil, {[2133] = true}}

recipes[203646] = {{1, PRI_TOKEN}, 4, nil, nil}
recipes[199208] = {{1, PRI_OPEN}, 2, {ISKAARA}, {[2024] = true}, nil}
recipes[212939] = {{1, PRI_OPEN}, "(.+:).*", nil, nil}

-- Enchanting knowledge/materials that need disenchant handling.
for _, itemID in ipairs({
  198689,198799,198694,198800,198798,198675,210234,210231,
  200939,200940,200941,200947,200942,200943,200945,200946,
  201356,201357,201358,201359
}) do
  disenchantItems[itemID] = {{1, PRI_OPEN}, nil, nil}
end

items[199197] = {{1, PRI_OPEN}, {VALDRAKKEN}, {[2112] = true}, nil}
items[201837] = {{1, PRI_OPEN}, nil, nil, -289433}

AddItems({
  198395, 195453, 194088, 193205, 194087, 194095, 194094, 194089, 194091, 194093, 194090, 199752,
  199753, 199754, 199755, 199756, 194540, 198843, 198852, 198854, 199061, 199062, 199065, 199066,
  199067, 199068, 200738, 205423, 205962, 205363, 208061, 208062, 208063, 208064, 208065, 208109,
  208110, 208111, 208112, 208113, 208114, 208115, 208116, 208117, 208118, 208119, 208120, 208121,
  208122, 208123, 208125, 208126, 208216, 208831, 207016, 207017, 207018, 207020, 209417, 210996,
  210770, 210917, 210923, 209837, 210790, 210468, 209604, 210762, 210756, 210768, 212384, 211950,
  212383, 211951, 217242, 213185, 213175, 213188, 213187, 213186, 213190, 213189, 213176, 213177,
}, 1, PRI_OPEN)
AddItems({
  201437,
}, 5, PRI_OPEN)
AddItems({
  190315, 190320, 190322, 190326, 190328, 190330, 190451,
}, 10, PRI_OPEN)
AddItems({
  204075, 204076, 204077, 204078,
}, 15, PRI_OPEN)
AddItems({
  204717, 211515, 208396,
}, 2, PRI_OPEN)

FastOpen:RegisterExpansionData({
  items = items,
  spellByName = spellByName,
  recipes = recipes,
  disenchantItems = disenchantItems,
  questRequirements = questRequirements,
  instaWQ = instaWQ,
})
