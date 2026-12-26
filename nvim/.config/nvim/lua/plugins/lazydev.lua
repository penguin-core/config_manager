-- Plugin that properly configures Lua language server for editing Neovim config, so that it knows
-- about Neovim's functions (`vim.*`) and the installed plugins
vim.pack.add({
	{ src = "https://github.com/folke/lazydev.nvim" },
})

require("lazydev").setup()
