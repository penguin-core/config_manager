-- Debugger, pauses your program so that you can go through it line by line and see the variables
-- DEPENDENCIES: lldb (for C, C++, Rust and Zig)
-- NOTE: Compile with debug information and without optimizations (`clang -g -O0 main.c -o main` for
-- example!). `cargo build` and `zig build` already do this by default.
vim.pack.add({
	{ src = "https://github.com/mfussenegger/nvim-dap" }, -- talks to the debugger
	{ src = "https://github.com/igorlfs/nvim-dap-view" }, -- shows variables, breakpoints, etc.
})

local dap = require("dap")
local dap_view = require("dap-view")

dap_view.setup({
	auto_toggle = "open", -- open when debugging starts and stay open, to still see the output
	winbar = {
		sections = { "scopes", "watches", "breakpoints", "threads", "repl", "console" },
		default_section = "scopes", -- variables of the current function
	},
	virtual_text = { enabled = true, position = "eol" }, -- show the values next to the code
})

vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
vim.fn.sign_define("DapBreakpointRejected", { text = "○", texthl = "DiagnosticError" })
vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticWarn", linehl = "CursorLine" })

-- lldb-dap comes with Homebrew's lldb and lets editors use the debugger
dap.adapters.lldb = {
	type = "executable",
	command = "/opt/homebrew/opt/lldb/bin/lldb-dap",
}

-- Hide executables that are not your programs, when choosing the program to debug
local hidden_paths = {
	"/%.", -- hidden files and folders (.git, .zig-cache, etc.)
	"%.dSYM/", -- debug information
	"/target/%w+/build/", -- created by cargo
	"/deps/",
	"/incremental/",
	"/CMakeFiles/", -- created by cmake
}
local function choose_program()
	local project_path = vim.fn.getcwd()
	return require("dap.utils").pick_file({
		filter = function(path)
			path = path:sub(#project_path + 1)
			return not vim.iter(hidden_paths):any(function(pattern)
				return path:find(pattern) ~= nil
			end)
		end,
	})
end

local launch = {
	name = "Run program",
	type = "lldb",
	request = "launch",
	program = choose_program,
	cwd = "${workspaceFolder}",
	console = "integratedTerminal", -- run in a terminal, so that you can type input
}

dap.configurations.c = { launch }
dap.configurations.cpp = { launch }
dap.configurations.zig = { launch }
dap.configurations.rust = {
	vim.tbl_extend("force", launch, {
		-- Show Vec, String, etc. in a readable way, using the script that comes with Rust
		initCommands = function()
			local rust_path = vim.trim(vim.fn.system("rustc --print sysroot"))
			return { "command script import " .. rust_path .. "/lib/rustlib/etc/lldb_lookup.py" }
		end,
	}),
}

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Add/remove breakpoint" })
vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Start debugging/continue" })
vim.keymap.set("n", "<leader>dr", dap.restart, { desc = "Restart the program" })
vim.keymap.set("n", "<leader>dq", function()
	dap.terminate()
	dap_view.close()
end, { desc = "Stop debugging and hide debug view" })
vim.keymap.set("n", "<leader>dv", dap_view.toggle, { desc = "Show/hide debug view" })

-- Use the arrow keys to go through the code, but only while debugging
local step_keys = {
	["<Down>"] = { dap.step_over, "Go to the next line" },
	["<Right>"] = { dap.step_into, "Go into the function" },
	["<Left>"] = { dap.step_out, "Leave the function" },
}
dap.listeners.on_session["step-keys"] = function(_, session)
	for key, step in pairs(step_keys) do
		if session then
			vim.keymap.set("n", key, step[1], { desc = step[2] })
		else
			pcall(vim.keymap.del, "n", key)
		end
	end
end
