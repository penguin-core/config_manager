-- Actions for the application layer (Right Command).
-- Which key opens which application is set in config.lua.

local applications = {}

-- Name under which the temporary application is saved. hs.settings is stored on
-- disk, so the assignment survives reloads and restarts.
local settingsKey = "temporaryApplication"

-- Launch the application, or focus it if it's already running.
-- Shows a message if that fails, for example because it isn't installed.
local function launchOrFocus(bundleID, name)
	if not hs.application.launchOrFocusByBundleID(bundleID) then
		hs.alert.show("Cannot open " .. (name or bundleID))
	end
end

-- Finder needs special handling because it is always running, even with no
-- window open. Focusing it then would only change the menu bar.
--
--   a window is visible         -> focus Finder
--   all windows are minimized   -> restore the first one
--   no windows                  -> open the Desktop folder
--
-- Limitation: Hammerspoon only sees windows on the current Space. If Finder's
-- only window is on another Space, this treats it as having no windows.
local function activateFinder(spec)
	local finder = hs.application.get(spec.bundleID)
	local minimized

	for _, window in ipairs(finder and finder:allWindows() or {}) do
		-- Finder also reports the desktop itself as a window. isStandard()
		-- skips that and keeps only normal windows.
		if window:isStandard() then
			-- Focus the application rather than this particular window, so
			-- Finder brings back whichever window was last active.
			if not window:isMinimized() then
				launchOrFocus(spec.bundleID, spec.name)
				return
			end

			-- Remember the first minimized window, but keep looking in case
			-- a visible one comes later.
			minimized = minimized or window
		end
	end

	if minimized then
		minimized:unminimize()
		minimized:focus()
	else
		hs.open(os.getenv("HOME") .. "/Desktop")
	end
end

-- Run the right action for one entry of config.applications.
local function activate(spec)
	-- Only look up the running application when allWindows is set. It is nil if
	-- the application isn't running, which falls through to launching it.
	local app = spec.allWindows and hs.application.get(spec.bundleID)

	if spec.behavior == "finder" then
		activateFinder(spec)
	elseif app then
		app:activate(true) -- true = bring all windows forward
	else
		launchOrFocus(spec.bundleID, spec.name)
	end
end

-- Save the frontmost application as the temporary one.
local function assignTemporary()
	local app = hs.application.frontmostApplication()
	local bundleID = app and app:bundleID()

	-- Some processes have no bundle ID, so they couldn't be reopened later.
	if not bundleID then
		hs.alert.show("Cannot assign current application")
		return
	end

	hs.settings.set(settingsKey, bundleID)
	hs.alert.show("Assigned: " .. (app:name() or bundleID))
end

-- Launch or focus the saved temporary application.
local function recallTemporary()
	local bundleID = hs.settings.get(settingsKey)

	if not bundleID then
		hs.alert.show("No temporary application assigned")
		return
	end

	launchOrFocus(bundleID)
end

-- Build the key -> function table for this layer. The functions are only created
-- here; the keyboard module calls them when a key is pressed.
function applications.bindings(config)
	local bindings = {}

	for key, spec in pairs(config.applications) do
		bindings[key] = function()
			activate(spec)
		end
	end

	-- Added last, so these replace an application that uses the same key.
	bindings[config.temporary.assign] = assignTemporary
	bindings[config.temporary.recall] = recallTemporary

	return bindings
end

return applications
