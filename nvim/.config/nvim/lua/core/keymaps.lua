-- Use CTRL+<hjkl> to switch between windows
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Move selected lines up or down with shift+j or shift+k
-- NOTE: "x" is visual mode only, "v" would also affect typing J or K inside a snippet placeholder
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selected lines down" })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selected lines up" })

-- Toggle diagnostics
vim.keymap.set("n", "<leader>td", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
	vim.cmd.redrawstatus() -- show or hide the number of errors, warnings, etc. too
	vim.print(vim.diagnostic.is_enabled() and "Diagnostics enabled!!!" or "Diagnostics disabled!!!")
end, { desc = "Toggle diagnostics" })

-- Toggle quickfix list
vim.keymap.set("n", "<leader>tq", function()
	local is_open = vim.fn.getqflist({ winid = 0 }).winid ~= 0
	vim.cmd(is_open and "cclose" or "copen")
end, { desc = "Toggle quickfix list" })

-- Clear search highlight, extra cursors (multicursor) and popups after pressing <Esc>
vim.keymap.set("n", "<Esc>", function()
	vim.cmd.nohlsearch()
	for _, name in ipairs({ "nvim.multicursor", "gitsigns_preview_inline" }) do
		vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace(name), 0, -1)
	end

	-- Close popups from the LSP (documentation, errors, etc.) and gitsigns (blame)
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if vim.w[win].lsp_floating_bufnr or vim.w[win].gitsigns_preview then
			vim.api.nvim_win_close(win, true)
		end
	end
end, { desc = "Clear search highlight, extra cursors and popups" })

-- Incremental selection based on the structure of the code
-- NOTE: `an` (grow) and `in` (shrink) are Neovim's default keymaps, `remap` is needed to use them
vim.keymap.set("n", "<Enter>", function()
	-- Only for normal files that have a treesitter parser, otherwise use the default <Enter>
	-- (it has its own use in quickfix list, command-line window, etc.)
	local has_parser = vim.treesitter.get_parser() ~= nil
	return vim.bo.buftype == "" and has_parser and "van" or "<Enter>"
end, { expr = true, remap = true, desc = "Start selection" })
vim.keymap.set("x", "<Enter>", "an", { remap = true, desc = "Grow selection" })
vim.keymap.set("x", "<Backspace>", "in", { remap = true, desc = "Shrink selection" })

-- Disable the default `gs` (sleep for a second) because it is the prefix for surround actions
-- (see mini.lua). Otherwise, Neovim freezes for a second if the next key is pressed too late.
vim.keymap.set({ "n", "x" }, "gs", "<Nop>", { desc = "Prefix for surround actions" })
