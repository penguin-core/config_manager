-- Jump to any text visible on the screen
-- Example: press gl, type the text to jump to and then press the label shown next to it
vim.pack.add({
	{ src = "https://github.com/folke/flash.nvim" },
})

require("flash").setup({
	modes = {
		-- Keep Neovim's default behavior for f, F, t, T, ; and ,
		char = { enabled = false },
	},
})

vim.keymap.set({ "n", "x", "o" }, "gl", function()
	require("flash").jump()
end, { desc = "Jump to text (go to label)" })
