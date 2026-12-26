-- Add git related signs to the gutter, as well as utilities for managing changes
vim.pack.add({
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
})

local gitsigns = require("gitsigns")

-- Color of the sign tells what changed (see rosepine.lua): green = added, blue = changed and
-- red = deleted. Neighboring lines join together to form a single bar.
local signs = {
	add = { text = "▌" },
	change = { text = "▌" },
	changedelete = { text = "▌" },
	delete = { text = "" }, -- points to the place where the lines were deleted
	topdelete = { text = "" },
}

gitsigns.setup({
	signs = signs,
	signs_staged = signs, -- same signs for staged changes, but with darker colors
})

-- Go to the next/previous change
-- NOTE: Neovim already uses `]c` and `[c` when comparing files (diff mode), so keep them there
local function go_to_change(key, direction)
	vim.keymap.set("n", key, function()
		if vim.wo.diff then
			vim.cmd.normal({ vim.v.count1 .. key, bang = true })
		else
			gitsigns.nav_hunk(direction, { target = "all" }) -- "all": include staged changes
		end
	end, { desc = "Go to " .. direction .. " git change" })
end
go_to_change("]c", "next")
go_to_change("[c", "prev")

vim.keymap.set("n", "<leader>gp", gitsigns.preview_hunk_inline, { desc = "Preview git change" })
vim.keymap.set("n", "<leader>gs", gitsigns.stage_hunk, { desc = "Stage/unstage git change" })
vim.keymap.set("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Reset git change" })

-- Stage or reset only the selected lines
vim.keymap.set("x", "<leader>gs", function()
	gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, { desc = "Stage/unstage selected lines" })
vim.keymap.set("x", "<leader>gr", function()
	gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, { desc = "Reset selected lines" })

vim.keymap.set("n", "<leader>gb", function()
	gitsigns.blame_line({ full = true })
end, { desc = "Show who last changed this line (blame)" })
vim.keymap.set("n", "<leader>gB", gitsigns.blame, { desc = "Show who last changed every line" })

vim.keymap.set("n", "<leader>gd", function()
	gitsigns.diffthis(nil, { unified = true })
end, { desc = "Show/hide deleted lines in current buffer" })
