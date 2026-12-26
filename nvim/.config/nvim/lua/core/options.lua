-- Set tabstops
vim.o.tabstop = 4 -- number of spaces that a tab character (\t) represents
vim.o.shiftwidth = 4 -- number of spaces used for each level of indentation
vim.o.softtabstop = -1 -- number of spaces tab inserts or backspace removes (-1 = use shiftwidth)
vim.o.expandtab = true -- insert spaces instead of a tab character when pressing tab

-- Make line numbers default
vim.o.number = true

-- Add relative line numbers to help with jumping
vim.o.relativenumber = true

-- Sync clipboard between OS and Neovim
vim.o.clipboard = "unnamedplus"

-- Enable break-indent
-- Makes wrapped lines align with the indentation of the original line
vim.o.breakindent = true

-- Wrap long lines between words instead of in the middle of a word
vim.o.linebreak = true

-- Save undo history (enables undo even after you quit and reopen file)
vim.o.undofile = true

-- Ask to save unsaved changes instead of showing an error (when using `:q` for example!)
vim.o.confirm = true

-- Case-insensitive searching unless \C or one or more capital letters is in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.o.signcolumn = "yes"

-- Decrease update time
-- If this many milliseconds nothing is typed the swap file will be written to disk.
-- Also used for the `CursorHold` autocommand event.
vim.o.updatetime = 250 -- default 4000 ms

-- Decrease mapped sequence wait time i.e. time neovim waits for a mapped sequence to complete
vim.o.timeoutlen = 500 -- default 1000 ms

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Keep the text on the same screen line when opening, closing or resizing horizontal splits
vim.o.splitkeep = "screen"

-- Sets how neovim will display certain whitespace characters in the editor
vim.o.list = true
vim.o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type
vim.o.inccommand = "split"

-- Highlight the entire line where the cursor is currently positioned
vim.o.cursorline = true

-- Create a vertical line in screen at the given column position
vim.o.colorcolumn = "100"

-- Set a default border style for floating windows
vim.o.winborder = "single"

-- Open files with all folds open (folding is enabled in treesitter.lua)
vim.o.foldlevelstart = 99

-- Detect .ll files as LLVM IR
-- By default, Neovim only does this when the first line looks like LLVM IR
vim.filetype.add({ extension = { ll = "llvm" } })
