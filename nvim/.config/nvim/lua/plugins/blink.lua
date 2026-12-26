-- Completion plugin with support for LSPs, cmdline, signature help, and snippets
vim.pack.add({
	-- NOTE: Must stay on version 1, because version 2 is still being developed
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
	{ src = "https://github.com/rafamadriz/friendly-snippets" }, -- Collection of snippets
})

require("blink.cmp").setup({
	keymap = {
		preset = "default", -- Mappings similar to built-in completions (`<C-y>` to accept)

		-- Use Neovim's default key for signature help, instead of `<C-k>` from the preset, because
		-- `<C-k>` is used to type special characters (`<C-k>->` for →, for example!)
		["<C-k>"] = false,
		["<C-s>"] = { "show_signature", "hide_signature", "fallback" },
	},

	-- Show a signature help window while typing arguments for a function
	signature = { enabled = true },

	sources = {
		-- Complete Neovim's functions and plugin names in Lua files (see lazydev.lua)
		per_filetype = {
			lua = { inherit_defaults = true, "lazydev" },
		},
		providers = {
			lazydev = {
				name = "LazyDev",
				module = "lazydev.integrations.blink",
				-- Make lazydev completions top priority (see `:h blink.cmp`)
				score_offset = 100,
			},
		},
	},
})
