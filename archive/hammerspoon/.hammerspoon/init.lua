-- This entire Hammerspoon config was written by Claude Opus 5.6.
--
-- Hammerspoon entry point. Hammerspoon runs this file at launch and on reload.
--
-- Two keyboard layers, each held with the right thumb:
--   Right Command + key  ->  launch or focus an application
--   Right Option  + key  ->  move or resize the focused window
--
-- Where things live:
--   config.lua                which key does what (the file to edit day to day)
--   modules/keyboard.lua      detects the layers and runs the matching action
--   modules/applications.lua  what the application actions do
--   modules/windows.lua       what the window actions do
--
-- Troubleshooting: errors appear in the Hammerspoon Console (menu bar icon >
-- Console). If no shortcut works at all, check that Hammerspoon still has the
-- Accessibility permission in System Settings > Privacy & Security.

-- Reload automatically whenever a .lua file in this directory is saved.
--
-- * It comes first so that, if a later line fails, the watcher is already
--   running and saving the fix reloads the config.
-- * It is deliberately global. Lua may garbage-collect a local once this file
--   finishes running, which would silently stop the watcher.
-- * ~/.hammerspoon is a symlink (created by stow), so pathToAbsolute resolves
--   it to the real directory, where the file changes actually happen.
-- * Only .lua files count, so editor swap and temporary files are ignored.
configWatcher = hs.pathwatcher.new(hs.fs.pathToAbsolute(hs.configdir), function(paths)
	for _, path in ipairs(paths) do
		if path:match("%.lua$") then
			hs.reload()
			return
		end
	end
end)
configWatcher:start()

-- require("modules.keyboard") loads modules/keyboard.lua, and so on.
local config = require("config")
local keyboard = require("modules.keyboard")
local applications = require("modules.applications")
local windows = require("modules.windows")

-- Each bindings() call turns its part of config.lua into a table of
-- key -> function. The keyboard module only looks up a key and calls the
-- function; it knows nothing about applications or windows.
keyboard.start({
	applications = applications.bindings(config),
	windows = windows.bindings(config),
})
