-- Actions for the window layer (Right Option).
-- Which key runs which action is set in config.lua.

local windows = {}

-- Actions that place the window in a fixed part of the screen.
--
-- Values are x, y, width, height as fractions of the usable display area (the
-- screen without the menu bar and Dock); 0, 0 is the top-left corner.
--
-- To add one, define it here and give it a key in config.lua. For example, the
-- left third would be:
--   leftThird = hs.geometry.unitrect(0, 0, 1 / 3, 1),
local layouts = {
	left = hs.geometry.unitrect(0, 0, 0.5, 1),
	right = hs.geometry.unitrect(0.5, 0, 0.5, 1),
	top = hs.geometry.unitrect(0, 0, 1, 0.5),
	bottom = hs.geometry.unitrect(0, 0.5, 1, 0.5),
	maximize = hs.geometry.unitrect(0, 0, 1, 1),
}

-- Apply an action to the focused window. The 0 at the end of the calls below is
-- the animation time in seconds: windows jump into place instantly.
local function execute(action)
	local window = hs.window.focusedWindow()

	-- Do nothing without a normal window. Dialogs and full-screen windows can't
	-- be arranged sensibly.
	if not window or not window:isStandard() or window:isFullScreen() then
		return
	end

	if layouts[action] then
		window:moveToUnit(layouts[action], 0)
	elseif action == "nextDisplay" then
		-- next() wraps around after the last display. With a single display it
		-- returns the same one, so the window stays where it is.
		-- false = resize in proportion to the new screen;
		-- true = keep the window inside the screen's edges.
		window:moveToScreen(window:screen():next(), false, true, 0)
	end
end

-- Build the key -> function table for this layer. The functions are only created
-- here; the keyboard module calls them when a key is pressed.
function windows.bindings(config)
	local bindings = {}

	for key, action in pairs(config.windows) do
		bindings[key] = function()
			execute(action)
		end
	end

	return bindings
end

return windows
