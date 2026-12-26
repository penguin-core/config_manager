-- Colorscheme
vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
})

require("rose-pine").setup({
	styles = {
		bold = false,
		italic = false,
		transparency = true,
	},
})

vim.cmd.colorscheme("rose-pine-moon")

vim.api.nvim_set_hl(0, "CursorLine", { bg = "#161b22" })
vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#161616" })

-- Lines shown at the top of the window (see treesitter_context.lua)
-- By default, they have no background, which makes them look like part of the code below
vim.api.nvim_set_hl(0, "TreesitterContext", { bg = "#161b22" })
vim.api.nvim_set_hl(0, "TreesitterContextLineNumber", { fg = "#6e6a86", bg = "#161b22" })

-- Git signs (see gitsigns.lua)
-- By default, changed and deleted lines are both pink, which makes it hard to tell them apart
vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = "#7ee83f" })
vim.api.nvim_set_hl(0, "GitSignsChange", { fg = "#6b8cff" })
vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = "#f85149" })

-- Use bold letters for errors, warnings, etc. next to the line number
for _, type in ipairs({ "Error", "Warn", "Info", "Hint" }) do
	vim.api.nvim_set_hl(0, "DiagnosticSign" .. type, { bold = true, update = true })
end
