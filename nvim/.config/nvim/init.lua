-- Set <space> as the leader key
-- NOTE: Must set leader key before plugins are loaded, otherwise wrong leader might be used
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")
require("core.autocommands")

-- Load plugins
-- NOTE: By default, `vim.pack` names a plugin after its repository. Set `name` in the plugin's file
-- when that is unclear. For example, rose-pine would be called "neovim" by default, because its
-- repo link is https://github.com/rose-pine/neovim, unless we manually change the name.
require("plugins.rosepine") -- Colorscheme
require("plugins.treesitter") -- Highlight, fold and select based on the code structure
require("plugins.treesitter_textobjects") -- Select and move between code textobjects
require("plugins.treesitter_context") -- Show the function, loop, etc. you are inside of
require("plugins.mini") -- Collection of small plugins
require("plugins.oil") -- File explorer
require("plugins.todo_comments") -- Highlight and search todo comments
require("plugins.snacks") -- Collection of small plugins
require("plugins.flash") -- Jump to text on the screen
require("plugins.fzf_lua") -- Search files, text, keymaps, etc.
require("plugins.lsp") -- Language servers (errors, go to definition, rename, etc.)
require("plugins.fidget") -- Extensible UI for Neovim notifications and LSP progress messages.
require("plugins.lazydev") -- Lua language server setup for Neovim config
require("plugins.blink") -- Completion and snippets
require("plugins.conform") -- Format code
require("plugins.gitsigns") -- Git signs, stage, reset, blame, etc.
require("plugins.dap") -- Debugger (breakpoints, go through the code line by line, etc.)
require("plugins.render_markdown") -- Make markdown files easier to read
require("plugins.vim_sleuth") -- Detect the indentation of a file
