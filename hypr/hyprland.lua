-- CachyOS Hyprland Configuration

require("config.animations")
require("config.autostart")
-- Noctalia regenerates the palette when the shell theme changes.
local loaded, palette = pcall(function() return require("noctalia").colors end)
require("config.colors")(loaded and palette or nil)
require("config.decorations")
require("config.variables")
require("config.environment")
require("config.inputs")
require("config.binds")
require("config.misc")
require("config.monitors")
require("config.windowrules")
require("config.workspaces")



