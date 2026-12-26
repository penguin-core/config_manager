-- File explorer, edit files and directories like text and save (`:w`) to apply the changes
-- Use `g?` inside oil to show all the keymaps
-- DEPENDENCIES: mini.icons (optional, for icons)
vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
})

require("oil").setup({
	-- Send deleted files to the trash instead of permanently deleting them
	delete_to_trash = true,

	-- Update the file list automatically when files are changed outside of oil
	watch_for_changes = true,

	view_options = {
		show_hidden = true, -- show hidden files and directories
		-- This function defines what will never be shown, even when `show_hidden` is set
		is_always_hidden = function(name, _)
			local hide_list = { "..", ".git", ".DS_Store" }
			return vim.list_contains(hide_list, name)
		end,
	},

	keymaps = {
		["q"] = { "actions.close", mode = "n" },
		-- Disable the following default keymaps, CTRL+<hjkl> is used to switch between windows
		["<C-h>"] = false,
		["<C-l>"] = false,
	},
})

vim.keymap.set("n", "<leader>-", "<cmd>Oil<CR>", { desc = "Open file explorer (oil.nvim)" })
