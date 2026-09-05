-- /fastopen opens the graphical FastOpen control panel.

local assert = _G.assert
local LibStub = _G.LibStub; assert(LibStub ~= nil, "LibStub")

local ADDON, P = ...
local FastOpen = LibStub("AceAddon-3.0"):GetAddon(ADDON)

FastOpen.slash_handler = function()
  if FastOpen.OpenControlPanel then
    FastOpen:OpenControlPanel()
  end
end

_G.SLASH_FastOpen_SWITCH1 = P.CONSOLE_CMD
_G.SlashCmdList["FastOpen_SWITCH"] = FastOpen.slash_handler

_G.BINDING_HEADER_FastOpen = ADDON
_G["BINDING_NAME_CLICK " .. P.BUTTON_FRAME .. ":LeftButton"] = _G.USABLE_ITEMS
