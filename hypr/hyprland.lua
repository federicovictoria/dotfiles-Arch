-- Add the modules directory to Lua's search path
local source = debug.getinfo(1, "S").source:sub(2)
local dir = source:match("(.*[/\\])") or "./"
package.path = dir .. "modules/?.lua;" .. package.path

-- Programs
local programs = {
	terminal = "kitty",
	fileManager = "thunar",
	menu = "wofi --show drun",
}

-- Modules
local monitors = require("monitors")
local autostart = require("autostart")
local env = require("env")
local permissions = require("permissions")
local look = require("look")
local input = require("input")
local window_rules = require("window_rules")
local zoom = require("zoom")
local bindings = require("bindings")

-- Setup
monitors.setup(hl)
autostart.setup(hl)
env.setup(hl)
permissions.setup(hl)
look.setup(hl)
input.setup(hl)
window_rules.setup(hl)
zoom.setup(hl)
bindings.setup(hl, programs)
