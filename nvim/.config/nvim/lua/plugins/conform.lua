-- Helps with (auto)formatting the code
-- DEPENDENCIES: formatters (see Brewfile)
vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
})

local conform = require("conform")

vim.g.format_on_save = true

conform.setup({
	default_format_opts = {
		-- "fallback": LSP formatting is used when no other formatters are available
		lsp_format = "fallback",
	},

	format_on_save = function()
		if vim.g.format_on_save then
			return { timeout_ms = 1000 } -- time in milliseconds to block for formatting
		end
	end,

	formatters_by_ft = {
		c = { "clang-format" },
		cpp = { "clang-format" },
		go = { "goimports", "gofumpt" },
		rust = { "rustfmt" },
		zig = { "zigfmt" },
		python = { "ruff_organize_imports", "ruff_format" },
		lua = { "stylua" },
	},
})

vim.keymap.set({ "n", "x" }, "<leader>f", conform.format, { desc = "Format buffer or selection" })

-- Toggle format on save
vim.keymap.set("n", "<leader>tf", function()
	vim.g.format_on_save = not vim.g.format_on_save
	vim.print(vim.g.format_on_save and "Format on save enabled!!!" or "Format on save disabled!!!")
end, { desc = "Toggle format on save" })

-- Save once without formatting (write, no format)
vim.api.nvim_create_user_command("Wnf", function()
	local format_on_save = vim.g.format_on_save
	vim.g.format_on_save = false
	local ok, err = pcall(vim.cmd.write)
	vim.g.format_on_save = format_on_save
	if not ok then
		vim.notify(err, vim.log.levels.ERROR)
	end
end, { desc = "Save without formatting" })
