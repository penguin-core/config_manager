-- All key assignments. This file is only data; the behavior is in modules/.
--
-- Key names are the ones in hs.keycodes.map: "a", "1", "tab", "return",
-- "space", "left", "f1" and so on. Names that aren't valid Lua identifiers
-- need brackets, for example ["1"] = ... or ["/"] = ...

return {
	-- Right Command + key: launch the application, or focus it if it's running.
	--
	-- Fields:
	--   name        label used in on-screen error messages
	--   bundleID    identifies the application. Unlike the name, it doesn't
	--               depend on what the .app file is called. To find one, run:
	--                 osascript -e 'id of app "Safari"'
	--   allWindows  (optional) bring every window forward, not just the last
	--               active one
	--   behavior    (optional) use special handling from modules/applications.lua;
	--               "finder" is the only one
	--
	-- "a" and "x" are taken by the temporary application below.
	applications = {
		d = {
			name = "Finder",
			bundleID = "com.apple.finder",
			behavior = "finder", -- opens Desktop when Finder has no window
		},
		r = {
			name = "Rex",
			bundleID = "com.superlogical.rex",
		},
		s = {
			name = "Safari",
			bundleID = "com.apple.Safari",
		},
		f = {
			name = "Firefox",
			bundleID = "org.mozilla.firefox",
		},
		p = {
			name = "Preview",
			bundleID = "com.apple.Preview",
		},
		q = {
			name = "Stickies",
			bundleID = "com.apple.Stickies",
			allWindows = true, -- each note is a separate window; show them all
		},
		-- "w" for "write": "n" is awkward to reach while holding Right Command.
		w = {
			name = "Notes",
			bundleID = "com.apple.Notes",
		},
		c = {
			name = "Calendar",
			bundleID = "com.apple.iCal",
		},
		o = {
			name = "Outlook",
			bundleID = "com.microsoft.Outlook",
		},
		t = {
			name = "Teams",
			bundleID = "com.microsoft.teams2",
		},
		v = {
			name = "VS Code",
			bundleID = "com.microsoft.VSCode",
		},
		z = {
			name = "Zotero",
			bundleID = "org.zotero.zotero",
		},
	},

	-- Right Command + key: a spare slot for whatever application you're using a
	-- lot right now but that doesn't deserve a permanent key.
	--   assign  remember the frontmost application
	--   recall  launch or focus the remembered application
	-- These share a layer with the applications above, and win if a key is used
	-- in both places.
	temporary = {
		assign = "a",
		recall = "x",
	},

	-- Right Option + key: arrange the focused window. W/A/S/D work like arrow
	-- keys: top, left, bottom and right half of the screen.
	-- The action names are defined in modules/windows.lua.
	windows = {
		w = "top",
		a = "left",
		s = "bottom",
		d = "right",
		f = "maximize", -- "f" for "full"
		tab = "nextDisplay",
	},
}
