-- Picker, search for files, text, keymaps, etc.
-- Use <F1> inside the picker to show all the keymaps
-- DEPENDENCIES: fzf, fd, ripgrep and mini.icons (optional, for icons)
vim.pack.add({
	{ src = "https://github.com/ibhagwan/fzf-lua" },
})

local fzf = require("fzf-lua")

fzf.setup({
	-- Use the same border as other floating windows (see `winborder` in options.lua)
	winopts = {
		border = "single",
		preview = { border = "single" },
	},

	-- Use the colors from the current colorscheme
	fzf_colors = true,

	actions = {
		files = {
			true, -- keep the default keymaps
			-- Send all the search results to quickfix list
			["ctrl-q"] = { fn = fzf.actions.file_sel_to_qf, prefix = "select-all" },
		},
	},
})

-- Use fzf-lua for Neovim's own menus (spelling suggestions, code actions, etc.)
fzf.register_ui_select()

vim.keymap.set("n", "<leader>sf", fzf.files, { desc = "Search files" })
vim.keymap.set("n", "<leader>so", fzf.oldfiles, { desc = "Search old files (recently opened)" })
vim.keymap.set("n", "<leader><leader>", fzf.buffers, { desc = "Search open buffers" })

-- NOTE: Add ` -- ` after the text to limit the files to search in, for example `malloc -- *.c`
vim.keymap.set("n", "<leader>sg", fzf.live_grep, { desc = "Search text in current project (grep)" })
vim.keymap.set("n", "<leader>/", fzf.lgrep_curbuf, { desc = "Search text in current buffer" })
vim.keymap.set("n", "<leader>sw", fzf.grep_cword, { desc = "Search word under the cursor" })
vim.keymap.set("x", "<leader>sw", fzf.grep_visual, { desc = "Search selected text" })
vim.keymap.set("n", "<leader>st", "<cmd>TodoFzfLua<CR>", { desc = "Search todo comments" })

vim.keymap.set("n", "<leader>sk", fzf.keymaps, { desc = "Search keymaps" })
vim.keymap.set("n", "<leader>sh", fzf.helptags, { desc = "Search help" })
vim.keymap.set("n", "<leader>sc", fzf.builtin, { desc = "Search all fzf-lua commands" })
vim.keymap.set("n", "<leader>sr", fzf.resume, { desc = "Resume last search" })
