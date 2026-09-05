-- FastOpen shared item-data registry
-- Expansion-specific data lives in settings/expansions/*.lua.

local assert = _G.assert
local pairs = _G.pairs
local type = _G.type
local LibStub = _G.LibStub; assert(LibStub ~= nil, "LibStub")

local ADDON = ...
local FastOpen = LibStub("AceAddon-3.0"):GetAddon(ADDON)

FastOpen.T_ITEM_REQUIRE_QUEST_NOT_COMPLETED = {}
FastOpen.T_INSTA_WQ = {}
FastOpen.T_SPELL_BY_NAME = {}
FastOpen.T_RECIPES = {}
FastOpen.T_DISENCHANT_ITEMS = {}
FastOpen.T_ITEMS = {}

local targets = {
  questRequirements = FastOpen.T_ITEM_REQUIRE_QUEST_NOT_COMPLETED,
  instaWQ = FastOpen.T_INSTA_WQ,
  spellByName = FastOpen.T_SPELL_BY_NAME,
  recipes = FastOpen.T_RECIPES,
  disenchantItems = FastOpen.T_DISENCHANT_ITEMS,
  items = FastOpen.T_ITEMS,
}

function FastOpen:RegisterExpansionData(data)
  assert(type(data) == "table", "Expansion data must be a table")
  for sourceName, target in pairs(targets) do
    local source = data[sourceName]
    if source then
      for key, value in pairs(source) do
        target[key] = value
      end
    end
  end
end
