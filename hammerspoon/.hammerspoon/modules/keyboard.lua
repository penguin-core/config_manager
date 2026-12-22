-- Detects the two keyboard layers and runs the action for the pressed key.
--
-- Why an event tap instead of hs.hotkey: hs.hotkey can't tell the left and right
-- modifier keys apart. An event tap sees every key press before other
-- applications do, including which physical modifier is held. That leaves the
-- left-hand modifiers free for normal use.
--
-- The callback below therefore runs on every key press and release. It returns:
--   true   block the event, so no application receives it
--   false  let the event through unchanged
--
-- What happens to a key press:
--   no layer key held, or another modifier held too  -> let through
--   assigned key                                     -> block, run its action
--   unassigned key                                   -> let through
--
-- Limitation: macOS hides key presses from event taps while a password field is
-- focused, so the shortcuts don't work there.

local keyboard = {}

local types = hs.eventtap.event.types
local autorepeat = hs.eventtap.event.properties.keyboardEventAutorepeat

-- Every event carries a number whose bits show which modifiers are held. macOS
-- gives the left and right keys separate bits:
--
--   0x01 left ctrl     0x08 left command     0x20 left option
--   0x02 left shift    0x10 right command    0x40 right option
--   0x04 right shift                         0x2000 right ctrl
--
-- Avoid right shift as a layer key: it would block typing capitals with it.
local rightCommand = 0x10
local rightOption = 0x40
local allModifiers = 0x207F -- all of the bits above combined

-- Kept outside start() so the tap isn't garbage-collected while in use.
local tap

-- Keys currently held down whose press we blocked: claimed[keyCode] = true.
-- Their repeats and release must be blocked too; otherwise an application would
-- see the end of a key press it never saw begin.
local claimed = {}

-- bindings.applications and bindings.windows are tables of key name -> function.
function keyboard.start(bindings)
	local layers = {
		[rightCommand] = bindings.applications,
		[rightOption] = bindings.windows,
	}

	tap = hs.eventtap.new({ types.keyDown, types.keyUp }, function(e)
		local keyCode = e:getKeyCode()

		-- Key released: block it only if we blocked the press. This uses
		-- claimed rather than the modifiers, because the layer key may have been
		-- released first.
		if e:getType() == types.keyUp then
			local wasClaimed = claimed[keyCode] == true
			claimed[keyCode] = nil
			return wasClaimed
		end

		-- Key held down: macOS keeps sending repeated presses. Treat them like
		-- the first press, without running the action again.
		if e:getProperty(autorepeat) == 1 then
			return claimed[keyCode] == true
		end

		-- A new press. Clear any leftover state, in case macOS never delivered
		-- this key's previous release (a password field can cause that).
		claimed[keyCode] = nil

		-- "&" keeps only the modifier bits and drops unrelated ones such as
		-- Caps Lock. The lookup succeeds only if the layer key is the sole
		-- modifier held, so Right Command + Shift + 4 still takes a screenshot.
		local layer = layers[e:rawFlags() & allModifiers]
		if not layer then
			return false
		end

		-- Key codes are numbers; the map turns them into names such as "a" or
		-- "tab". Unassigned keys go through, so Right Command + Return, Delete,
		-- the arrows and so on work as usual.
		local action = layer[hs.keycodes.map[keyCode]]
		if not action then
			return false
		end

		claimed[keyCode] = true

		-- Run the action just after this callback returns, not inside it. macOS
		-- waits for the callback before delivering the key press, so a slow
		-- application would otherwise hold up all typing.
		hs.timer.doAfter(0, action)

		return true
	end)

	tap:start()
end

return keyboard
