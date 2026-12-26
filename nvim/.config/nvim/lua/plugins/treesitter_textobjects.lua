-- Select and move between functions, classes and arguments based on the structure of the code
-- DEPENDENCIES: treesitter parsers (see treesitter.lua)
vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" },
})

require("nvim-treesitter-textobjects").setup({
	select = {
		-- Automatically jump forward to the next textobject if the cursor is not inside one
		lookahead = true,

		-- Select whole lines, so that deleting a function or class doesn't leave an empty line behind
		selection_modes = {
			["@function.outer"] = "V",
			["@class.outer"] = "V",
		},
	},
})

-- Select textobjects, use with visual mode or an operator (`vaf`, `daf`, `cia` for example!)
local select = require("nvim-treesitter-textobjects.select")

vim.keymap.set({ "x", "o" }, "af", function()
	select.select_textobject("@function.outer")
end, { desc = "Around a function" })
vim.keymap.set({ "x", "o" }, "if", function()
	select.select_textobject("@function.inner")
end, { desc = "Inside a function" })

vim.keymap.set({ "x", "o" }, "ac", function()
	select.select_textobject("@class.outer")
end, { desc = "Around a class" })
vim.keymap.set({ "x", "o" }, "ic", function()
	select.select_textobject("@class.inner")
end, { desc = "Inside a class" })

vim.keymap.set({ "x", "o" }, "aa", function()
	select.select_textobject("@parameter.outer")
end, { desc = "Around an argument" })
vim.keymap.set({ "x", "o" }, "ia", function()
	select.select_textobject("@parameter.inner")
end, { desc = "Inside an argument" })

-- Move between functions
local move = require("nvim-treesitter-textobjects.move")

vim.keymap.set({ "n", "x", "o" }, "]f", function()
	move.goto_next_start("@function.outer")
end, { desc = "Next function" })
vim.keymap.set({ "n", "x", "o" }, "[f", function()
	move.goto_previous_start("@function.outer")
end, { desc = "Previous function" })
