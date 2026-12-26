-- Show progress of language servers (loading, indexing, etc.) in the bottom right corner
vim.pack.add({
	{ src = "https://github.com/j-hui/fidget.nvim" },
})

require("fidget").setup({
	notification = {
		window = {
			winblend = 0, -- fully opaque
		},
	},
})
