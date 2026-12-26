-- A collection of small QoL plugins for Neovim
-- Everything is disabled by default, only the ones listed below are enabled
vim.pack.add({
	{ src = "https://github.com/folke/snacks.nvim" },
})

require("snacks").setup({
	-- Visualize indent guides and scopes based on treesitter or indent
	indent = { enabled = true },

	-- Disable slow features (treesitter, LSP, etc.) in big files (more than 1.5 MB by default)
	bigfile = { enabled = true },

	-- Highlight other uses of the word under the cursor (needs a language server)
	words = { enabled = true },

	-- Show errors, warnings, etc. on the left of the line number and git signs on the right, so
	-- that they do not hide each other
	statuscolumn = {
		enabled = true,
		left = { "sign", "fold" },
		right = { "git" },
	},
})

-- Update the statusline and the signs next to the line number right away, instead of on the next
-- cursor move
-- NOTE: snacks remembers the signs for 50 ms, so wait a little longer than that to get the new ones
local function update_status()
	vim.defer_fn(function()
		vim.api.nvim__redraw({ statusline = true, statuscolumn = true })
	end, 100)
end
local group = vim.api.nvim_create_augroup("update-status", { clear = true })
vim.api.nvim_create_autocmd("DiagnosticChanged", {
	desc = "Update signs when errors, warnings, etc. change",
	group = group,
	callback = update_status,
})
vim.api.nvim_create_autocmd("User", {
	desc = "Update signs when git changes are updated",
	group = group,
	pattern = "GitSignsUpdate",
	callback = update_status,
})
