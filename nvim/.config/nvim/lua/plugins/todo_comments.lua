-- Highlight and search for todo comments like
-- FIX, TODO, HACK, WARN, PERF, NOTE, TEST
-- NOTE: The keyword must be inside a comment and followed by a colon, just like this one
vim.pack.add({
	{ src = "https://github.com/folke/todo-comments.nvim" },
})

require("todo-comments").setup({
	-- Don't show icons in the sign column
	signs = false,
})
