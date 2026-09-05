-- FastOpen graphical control panel additions.
-- /fastopen opens the AceConfig dialog; former slash-command actions live here.

local assert = _G.assert
local C_Container = _G.C_Container
local GetLocale = _G.GetLocale
local GetItemInfo = _G.GetItemInfo or (_G.C_Item and _G.C_Item.GetItemInfo)
local LibStub = _G.LibStub; assert(LibStub ~= nil, "LibStub")
local NUM_TOTAL_EQUIPPED_BAG_SLOTS = _G.NUM_TOTAL_EQUIPPED_BAG_SLOTS
local BACKPACK_CONTAINER = _G.BACKPACK_CONTAINER
local pairs = _G.pairs
local sort = _G.table.sort
local tonumber = _G.tonumber
local tostring = _G.tostring
local type = _G.type

local ADDON, P = ...
local FastOpen = LibStub("AceAddon-3.0"):GetAddon(ADDON)
local AceConfigDialog = LibStub("AceConfigDialog-3.0")
local AceConfigRegistry = LibStub("AceConfigRegistry-3.0")

local PRI_OPEN = P.PRI_OPEN; assert(PRI_OPEN ~= nil, "PRI_OPEN")
local T_CHECK = P.T_CHECK; assert(T_CHECK ~= nil, "T_CHECK")
local T_USE = P.T_USE; assert(T_USE ~= nil, "T_USE")
local print = P.print; assert(print ~= nil, "print")

local isGerman = GetLocale and GetLocale() == "deDE"
local function TXT(de, en)
  return isGerman and de or en
end

local trackItemID = ""
local trackQuantity = "1"
local removeTrackItemID = ""
local removeBlacklistItemID = ""
local removeQuestBlacklistItemID = ""
local diagnosticItemID = ""
local diagnosticSpellID = ""

local function Notify()
  AceConfigRegistry:NotifyChange(P.FastOpen_TITLE)
end

local function HasEntries(t)
  if type(t) ~= "table" then return false end
  for key in pairs(t) do
    if type(key) == "number" and key > 0 then
      return true
    end
  end
  return false
end

local function NormalizeMarker(t)
  if type(t) ~= "table" then return end
  t[0] = HasEntries(t) and true or nil
end

local function ItemListText(t, trackList)
  if type(t) ~= "table" then
    return TXT("Keine Einträge.", "No entries.")
  end

  local ids = {}
  for itemID in pairs(t) do
    if type(itemID) == "number" and itemID > 0 then
      ids[#ids + 1] = itemID
    end
  end
  sort(ids)

  if #ids == 0 then
    return TXT("Keine Einträge.", "No entries.")
  end

  local lines = {}
  for _, itemID in ipairs(ids) do
    local name = GetItemInfo and GetItemInfo(itemID)
    if trackList then
      local data = t[itemID]
      local qty = data and data[1] and data[1][1] or 1
      lines[#lines + 1] = tostring(itemID) .. "  -  " .. (name or TXT("Unbekanntes Item", "Unknown item")) .. "  x" .. tostring(qty)
    else
      lines[#lines + 1] = tostring(itemID) .. "  -  " .. (name or TXT("Unbekanntes Item", "Unknown item"))
    end
  end
  return table.concat(lines, "\n")
end

local function AddTrackedItem()
  local itemID = tonumber(trackItemID)
  local quantity = tonumber(trackQuantity) or 1
  if not itemID or itemID <= 0 then
    print(TXT("Ungültige Item-ID.", "Invalid item ID."))
    return
  end
  if quantity < 1 then quantity = 1 end
  quantity = math.floor(quantity)

  if type(FastOpen.AceDB.profile.T_TRACKLIST) ~= "table" then
    FastOpen.AceDB.profile.T_TRACKLIST = {}
  end

  FastOpen.AceDB.profile.T_TRACKLIST[itemID] = {{quantity, PRI_OPEN}, nil, nil}
  T_CHECK[itemID] = nil
  T_USE[itemID] = nil
  FastOpen:BAG_UPDATE()
  print(TXT("Item zur eigenen Tracklist hinzugefügt:", "Item added to custom track list:"), itemID, "x" .. quantity)
  Notify()
end

local function RemoveTrackedItem()
  local itemID = tonumber(removeTrackItemID)
  if not itemID or itemID <= 0 then
    print(TXT("Ungültige Item-ID.", "Invalid item ID."))
    return
  end

  if type(FastOpen.AceDB.profile.T_TRACKLIST) == "table" then
    FastOpen.AceDB.profile.T_TRACKLIST[itemID] = nil
  end
  T_CHECK[itemID] = nil
  T_USE[itemID] = nil
  FastOpen:BAG_UPDATE()
  print(TXT("Item aus der eigenen Tracklist entfernt:", "Item removed from custom track list:"), itemID)
  Notify()
end

local function RemoveBlacklistItem(isQuest)
  local raw = isQuest and removeQuestBlacklistItemID or removeBlacklistItemID
  local itemID = tonumber(raw)
  if not itemID or itemID <= 0 then
    print(TXT("Ungültige Item-ID.", "Invalid item ID."))
    return
  end

  local key = isQuest and "T_BLACKLIST_Q" or "T_BLACKLIST"
  local list = FastOpen.AceDB.profile[key]
  if type(list) == "table" then
    list[itemID] = nil
    NormalizeMarker(list)
  end

  T_CHECK[itemID] = nil
  T_USE[itemID] = nil
  if isQuest then
    FastOpen:QBUpdate()
  else
    FastOpen:BAG_UPDATE()
  end
  print(TXT("Item von der Blacklist entfernt:", "Item removed from blacklist:"), itemID)
  Notify()
end

local function ResetButton()
  if FastOpen:inCombat() then
    print(TXT("Der Button kann im Kampf nicht zurückgesetzt werden.", "The button cannot be reset while in combat."))
    return
  end
  if FastOpen.BF then
    FastOpen:ButtonReset()
  end
end

local function SetProfiling(value)
  FastOpen.AceDB.profile.profiling = value and true or false
  FastOpen.profileOn = value and true or nil
  FastOpen.profileSession = nil
  FastOpen.profileCount = nil
  FastOpen.profileTotal = nil
  FastOpen.profileMaxRun = nil
end

local function DumpBags()
  if not C_Container or not C_Container.GetContainerNumSlots or not C_Container.GetContainerItemID then
    print(TXT("Container-API nicht verfügbar.", "Container API is not available."))
    return
  end

  print(TXT("FastOpen Taschen-Dump:", "FastOpen bag dump:"))
  for bag = BACKPACK_CONTAINER, NUM_TOTAL_EQUIPPED_BAG_SLOTS do
    local slots = C_Container.GetContainerNumSlots(bag)
    for slot = 1, slots do
      local itemID = C_Container.GetContainerItemID(bag, slot)
      if itemID then
        local name = GetItemInfo and GetItemInfo(itemID)
        print("Bag", bag, "Slot", slot, "ItemID", itemID, name or "")
      end
    end
  end
end

local function TestItemTooltip()
  local itemID = tonumber(diagnosticItemID)
  if not itemID or itemID <= 0 then
    print(TXT("Ungültige Item-ID.", "Invalid item ID."))
    return
  end

  if C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerItemID then
    for bag = BACKPACK_CONTAINER, NUM_TOTAL_EQUIPPED_BAG_SLOTS do
      local slots = C_Container.GetContainerNumSlots(bag)
      for slot = 1, slots do
        if C_Container.GetContainerItemID(bag, slot) == itemID then
          print(TXT("Tooltip aus der Tasche:", "Tooltip from bag:"), itemID)
          FastOpen:PrintTooltip(FastOpen:GetTooltipLinesByBagItem(bag, slot))
          return
        end
      end
    end
  end

  print(TXT("Tooltip über Item-ID:", "Tooltip by item ID:"), itemID)
  FastOpen:PrintTooltip(FastOpen:GetTooltipLinesByID(itemID))
end

local function TestSpellTooltip()
  local spellID = tonumber(diagnosticSpellID)
  if not spellID or spellID <= 0 then
    print(TXT("Ungültige Spell-ID.", "Invalid spell ID."))
    return
  end

  print(TXT("Tooltip über Spell-ID:", "Tooltip by spell ID:"), spellID)
  FastOpen:PrintTooltip(FastOpen:GetTooltipLinesBySpellID(spellID))
end

local function BuildToolsOptions()
  return {
    order = 4,
    name = TXT("Tools / Eigene Items", "Tools / Custom Items"),
    type = "group",
    args = {
      intro = {
        order = 1,
        type = "description",
        name = TXT(
          "Hier findest du die Funktionen, die früher über /fastopen-Unterbefehle erreichbar waren.\n",
          "This page contains the functions that previously required /fastopen subcommands.\n"
        ),
        fontSize = "medium",
      },

      customHeader = {
        order = 10,
        type = "header",
        name = TXT("Eigene Tracklist", "Custom track list"),
      },
      trackItemID = {
        order = 11,
        type = "input",
        name = TXT("Item-ID", "Item ID"),
        desc = TXT("Item, das FastOpen zusätzlich erkennen soll.", "Item FastOpen should additionally track."),
        get = function() return trackItemID end,
        set = function(_, value) trackItemID = value or "" end,
      },
      trackQuantity = {
        order = 12,
        type = "input",
        name = TXT("Mindestmenge", "Minimum quantity"),
        desc = TXT("Ab welcher Anzahl das Item verwendet werden soll.", "Minimum stack size before the item is used."),
        get = function() return trackQuantity end,
        set = function(_, value) trackQuantity = value or "1" end,
      },
      addTrack = {
        order = 13,
        type = "execute",
        name = TXT("Item hinzufügen", "Add item"),
        func = AddTrackedItem,
      },
      trackList = {
        order = 14,
        type = "description",
        name = function()
          return "\n" .. TXT("Aktuelle Tracklist:\n", "Current track list:\n") ..
            ItemListText(FastOpen.AceDB.profile.T_TRACKLIST, true)
        end,
      },
      removeTrackID = {
        order = 15,
        type = "input",
        name = TXT("Tracklist Item-ID entfernen", "Remove track-list item ID"),
        get = function() return removeTrackItemID end,
        set = function(_, value) removeTrackItemID = value or "" end,
      },
      removeTrack = {
        order = 16,
        type = "execute",
        name = TXT("Aus Tracklist entfernen", "Remove from track list"),
        func = RemoveTrackedItem,
      },

      blacklistHeader = {
        order = 20,
        type = "header",
        name = TXT("Permanente Blacklist", "Permanent blacklist"),
      },
      blacklistList = {
        order = 21,
        type = "description",
        name = function()
          return TXT("Item-Button:\n", "Item button:\n") ..
            ItemListText(FastOpen.AceDB.profile.T_BLACKLIST, false)
        end,
      },
      removeBlacklistID = {
        order = 22,
        type = "input",
        name = TXT("Item-ID von Blacklist entfernen", "Remove item ID from blacklist"),
        get = function() return removeBlacklistItemID end,
        set = function(_, value) removeBlacklistItemID = value or "" end,
      },
      removeBlacklist = {
        order = 23,
        type = "execute",
        name = TXT("Item entfernen", "Remove item"),
        func = function() RemoveBlacklistItem(false) end,
      },
      questBlacklistList = {
        order = 24,
        type = "description",
        name = function()
          return "\n" .. TXT("Questleiste:\n", "Quest bar:\n") ..
            ItemListText(FastOpen.AceDB.profile.T_BLACKLIST_Q, false)
        end,
      },
      removeQuestBlacklistID = {
        order = 25,
        type = "input",
        name = TXT("Quest-Item-ID von Blacklist entfernen", "Remove quest item ID from blacklist"),
        get = function() return removeQuestBlacklistItemID end,
        set = function(_, value) removeQuestBlacklistItemID = value or "" end,
      },
      removeQuestBlacklist = {
        order = 26,
        type = "execute",
        name = TXT("Quest-Item entfernen", "Remove quest item"),
        func = function() RemoveBlacklistItem(true) end,
      },
      clearBlacklist = {
        order = 27,
        type = "execute",
        name = TXT("Alle permanenten Blacklists leeren", "Clear all permanent blacklists"),
        confirm = true,
        confirmText = TXT(
          "Wirklich die Item- und Quest-Blacklist vollständig leeren?",
          "Really clear both the item and quest blacklists?"
        ),
        func = function()
          FastOpen:BlacklistReset()
          Notify()
        end,
      },

      buttonHeader = {
        order = 30,
        type = "header",
        name = TXT("Button-Werkzeuge", "Button tools"),
      },
      resetButton = {
        order = 31,
        type = "execute",
        name = TXT("Button zurücksetzen", "Reset button"),
        desc = TXT("Setzt die Button-Position auf den Standard zurück.", "Resets the button position to its default."),
        func = ResetButton,
      },
    },
  }
end

local function BuildDiagnosticsOptions()
  return {
    order = 5,
    name = TXT("Diagnose", "Diagnostics"),
    type = "group",
    args = {
      info = {
        order = 1,
        type = "description",
        name = TXT(
          "Diese Werkzeuge sind hauptsächlich für Fehlersuche gedacht. Ausgaben erscheinen im Chat.\n",
          "These tools are mainly intended for troubleshooting. Output is written to chat.\n"
        ),
      },
      verbose = {
        order = 10,
        type = "toggle",
        name = TXT("Verbose-Modus", "Verbose mode"),
        get = function() return FastOpen.AceDB.profile.verbose end,
        set = function(_, value) FastOpen.AceDB.profile.verbose = value end,
      },
      profiling = {
        order = 11,
        type = "toggle",
        name = TXT("Profiling", "Profiling"),
        get = function() return FastOpen.profileOn and true or false end,
        set = function(_, value) SetProfiling(value) end,
      },
      bagDump = {
        order = 12,
        type = "execute",
        name = TXT("Taschen-Dump ausgeben", "Print bag dump"),
        func = DumpBags,
      },
      itemHeader = {
        order = 20,
        type = "header",
        name = TXT("Tooltip-Test", "Tooltip test"),
      },
      diagnosticItemID = {
        order = 21,
        type = "input",
        name = TXT("Item-ID testen", "Test item ID"),
        get = function() return diagnosticItemID end,
        set = function(_, value) diagnosticItemID = value or "" end,
      },
      testItem = {
        order = 22,
        type = "execute",
        name = TXT("Item-Tooltip ausgeben", "Print item tooltip"),
        func = TestItemTooltip,
      },
      diagnosticSpellID = {
        order = 23,
        type = "input",
        name = TXT("Spell-ID testen", "Test spell ID"),
        get = function() return diagnosticSpellID end,
        set = function(_, value) diagnosticSpellID = value or "" end,
      },
      testSpell = {
        order = 24,
        type = "execute",
        name = TXT("Spell-Tooltip ausgeben", "Print spell tooltip"),
        func = TestSpellTooltip,
      },
    },
  }
end

local OriginalOptionsLoad = FastOpen.OptionsLoad
assert(OriginalOptionsLoad ~= nil, "OptionsLoad")

function FastOpen:OptionsLoad()
  OriginalOptionsLoad(self)

  local options = AceConfigRegistry:GetOptionsTable(P.FastOpen_TITLE, "dialog", "AceConfigDialog-3.0")
  if options and options.args then
    options.args.fastOpenIntro = {
      order = 0.5,
      type = "description",
      name = TXT(
        "Tipp: /fastopen öffnet dieses Fenster direkt.\n",
        "Tip: /fastopen opens this window directly.\n"
      ),
    }
    options.args.fastOpenTools = BuildToolsOptions()
    options.args.fastOpenDiagnostics = BuildDiagnosticsOptions()
  end

  if AceConfigDialog.SetDefaultSize then
    AceConfigDialog:SetDefaultSize(P.FastOpen_TITLE, 760, 640)
  end
  Notify()
end

function FastOpen:OpenControlPanel()
  AceConfigDialog:Open(P.FastOpen_TITLE)
end
