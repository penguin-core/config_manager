-- Collection of various small independent plugins/modules from mini.nvim library
vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.nvim" },
})

-- Icon provider
require("mini.icons").setup()

-- Statusline
local statusline = require("mini.statusline")
statusline.setup()
-- Set the section for cursor location to LINE/TOTAL LINES:COLUMN
-- Default is <cursor line>|<total lines>│<cursor column>|<total columns>
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function()
	return "%2l/%L:%-2v"
end

-- Number of added, changed and deleted lines, in the same colors as the git signs
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_diff = function(args)
	local status = vim.b.gitsigns_status_dict
	if not status or statusline.is_truncated(args.trunc_width) then
		return ""
	end
	local parts = {}
	local function add(count, icon, highlight)
		if (count or 0) > 0 then
			table.insert(parts, ("%%#(%%$%s$%s%d%%#)"):format(highlight, icon, count))
		end
	end
	add(status.added, "+", "GitSignsAdd")
	add(status.changed, "~", "GitSignsChange")
	add(status.removed, "-", "GitSignsDelete")
	return table.concat(parts, " ")
end

-- Number of errors, warnings, etc. (E1 W4 for example!)
-- NOTE: Remove "Sign" from the highlight names, because those are bold (see rosepine.lua)
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_diagnostics = function(args)
	local status = vim.diagnostic.is_enabled() and vim.diagnostic.status() or ""
	if status == "" or statusline.is_truncated(args.trunc_width) then
		return ""
	end
	status = status:gsub(":", ""):gsub("Sign", "")
	return (vim.b.gitsigns_head and "│ " or "") .. status -- divider between git and errors
end

-- Do not show the number of language servers
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_lsp = function()
	return ""
end

-- Surround Actions
-- Example: gsaiw" (add " around a word), gsd" (delete "), gsr"' (replace " with ')
require("mini.surround").setup({
	mappings = {
		add = "gsa",
		delete = "gsd",
		replace = "gsr",
		-- Disable the rest to keep it simple
		find = "",
		find_left = "",
		highlight = "",
		suffix_last = "",
		suffix_next = "",
	},
})

-- Autopairs
-- NOTE: Do not add a closing quote right after the same quote. Otherwise, typing three of them
-- (code block in markdown or docstring in python for example!) gives four.
require("mini.pairs").setup({
	mappings = {
		["`"] = { neigh_pattern = "^[^\\`]" },
		['"'] = { neigh_pattern = '^[^\\"]' },
		["'"] = { neigh_pattern = "^[^%a\\']" }, -- %a: also not after a letter (don't for example!)
	},
})
