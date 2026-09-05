-- FastOpen expansion data: Classic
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


-- General openables / conversion items.
AddItems({
  5523, 5524, 7973, 16885, 21813,
}, 1, PRI_OPEN)
AddItems({
  2934,
}, 3, PRI_OPEN)

-- Argent Dawn reputation token.
spellByName[17047] = {{1, PRI_REP}, nil, nil} -- Argent Dawn Valor Token

FastOpen:RegisterExpansionData({
  items = items,
  spellByName = spellByName,
  recipes = recipes,
  disenchantItems = disenchantItems,
  questRequirements = questRequirements,
  instaWQ = instaWQ,
})
