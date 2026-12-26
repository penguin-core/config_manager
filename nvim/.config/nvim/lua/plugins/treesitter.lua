-- Install and update treesitter parsers. Neovim uses these parsers to understand the structure of
-- the code, which is needed for highlighting, folding and selecting text based on the code.
-- DEPENDENCIES: tree-sitter-cli (installed via your package manager) and a C compiler

-- Update all the installed parsers when the plugin is updated
-- (each version of the plugin needs matching parsers)
-- NOTE: Must be created before `vim.pack.add`
vim.api.nvim_create_autocmd("PackChanged", {
	desc = "Update treesitter parsers",
	group = vim.api.nvim_create_augroup("treesitter-update", { clear = true }),
	callback = function(event)
		if event.data.spec.name == "nvim-treesitter" and event.data.kind == "update" then
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

-- Ensures the following parsers are always installed
-- Need a new language? Just add here, it will be automatically installed.
require("nvim-treesitter").install({
	-- Languages
	"c",
	"cpp",
	"go",
	"gomod",
	"rust",
	"zig",
	"python",
	"lua",
	"bash",
	"zsh",

	-- Vim script (also used by the command-line window, `q:`)
	-- NOTE: Neovim comes with this parser, but its version is too old for textobjects and context
	"vim",

	-- Compiler related (LLVM IR, MLIR, TableGen, assembly and output of objdump)
	"llvm",
	"mlir",
	"tablegen",
	"asm",
	"nasm",
	"objdump",

	-- Build, config and text files
	"cmake",
	"make",
	"json",
	"toml",
	"yaml",
	"markdown",
	"markdown_inline",
	"gitcommit",
})

-- Enable treesitter features when a file is opened
-- NOTE: Treesitter indent is not enabled because it gets the indent wrong while the code is
-- incomplete (missing closing bracket for example!). Neovim's default indent works better.
vim.api.nvim_create_autocmd("FileType", {
	desc = "Enable treesitter features",
	group = vim.api.nvim_create_augroup("treesitter-features", { clear = true }),
	callback = function()
		-- Enable highlight (stop here if there is no parser for the file)
		if not pcall(vim.treesitter.start) then
			return
		end

		-- Enable folding (`za` to open or close a fold, `zR` to open all and `zM` to close all)
		vim.wo[0][0].foldexpr = vim.treesitter.foldexpr
		vim.wo[0][0].foldmethod = "expr"
	end,
})
