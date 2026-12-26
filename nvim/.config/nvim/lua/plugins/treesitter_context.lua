-- Show the function, loop, etc. you are inside of at the top of the window
vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter-context" },
})

local context = require("treesitter-context")

context.setup({
	max_lines = 5, -- outermost lines are dropped first (namespace for example!)
	multiline_threshold = 1, -- only show the first line of a long function signature
})

vim.keymap.set("n", "<leader>tc", context.toggle, { desc = "Toggle code context" })
