-- Language servers, they provide errors, go to definition, rename, etc.
-- nvim-lspconfig only provides the default config (command, filetypes, etc.) for each server
-- DEPENDENCIES: language servers (see Brewfile), fzf-lua
vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
})

-- Let Neovim find the tools that come with Homebrew's LLVM (clangd, clang-format, mlir-lsp-server,
-- etc.). Homebrew installs them in the following folder, but the terminal doesn't look there for
-- commands (the folder is not in PATH), so Neovim can't find them either.
-- NOTE: Must add the folder to the end of PATH. Neovim uses the first match, so if it is added to
-- the start, Homebrew's clang will be used inside Neovim instead of the default one from Apple.
local llvm_path = "/opt/homebrew/opt/llvm/bin"
vim.env.PATH = vim.env.PATH .. ":" .. llvm_path

-- Use clangd from Homebrew instead of the one from Apple, which is older
if vim.fn.executable(llvm_path .. "/clangd") == 1 then
	vim.lsp.config("clangd", { cmd = { llvm_path .. "/clangd" } })
end

-- Enable following language servers, only if they are installed
-- Need a new language server? Install it and add here (name of the server = command to run it)
local servers = {
	clangd = "clangd",
	gopls = "gopls",
	rust_analyzer = "rust-analyzer",
	zls = "zls",
	ty = "ty",
	ruff = "ruff",
	lua_ls = "lua-language-server",
	mlir_lsp_server = "mlir-lsp-server",
	tblgen_lsp_server = "tblgen-lsp-server",
}
for server, command in pairs(servers) do
	if vim.fn.executable(command) == 1 then
		vim.lsp.enable(server)
	end
end

-- Set how the errors, warnings, etc. (diagnostics) are shown
vim.diagnostic.config({
	severity_sort = true, -- show errors before warnings
	underline = { severity = vim.diagnostic.severity.ERROR }, -- only underline errors
	virtual_text = { source = "if_many", spacing = 2 }, -- show the message at the end of the line
	float = { source = "if_many" },
})

vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show full error message" })

-- Set the following keymaps only when a language server is running for the file
-- NOTE: Neovim already has keymaps for rename (`grn`), code action (`gra`) and documentation (`K`)
vim.api.nvim_create_autocmd("LspAttach", {
	desc = "Set LSP keymaps",
	group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
	callback = function(event)
		local fzf = require("fzf-lua")
		local map = function(keys, func, desc)
			vim.keymap.set("n", keys, func, { buf = event.buf, desc = desc })
		end

		map("gd", fzf.lsp_definitions, "Go to definition")
		map("grr", fzf.lsp_references, "Go to references")
		map("gri", fzf.lsp_implementations, "Go to implementations")
		map("grt", fzf.lsp_typedefs, "Go to type definition")

		map("<leader>ss", fzf.lsp_document_symbols, "Search symbols in current buffer")
		map("<leader>sS", fzf.lsp_live_workspace_symbols, "Search symbols in current project")
		map("<leader>sd", fzf.diagnostics_workspace, "Search diagnostics (errors, warnings, etc.)")
	end,
})
