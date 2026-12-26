-- Improve viewing Markdown
vim.pack.add({
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
})

local markdown = require("render-markdown")

markdown.setup({
	sign = { enabled = false }, -- keep the sign column for errors, warnings, etc.
})

vim.keymap.set("n", "<leader>tm", markdown.buf_toggle, { desc = "Toggle markdown rendering" })
