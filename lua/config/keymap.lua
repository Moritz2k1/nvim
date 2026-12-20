local map = vim.keymap.set

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Disable sideways mouse scrolling
map("", "<ScrollWheelLeft>", "<Nop>")
map("", "<ScrollWheelRight>", "<Nop>")

-- Move splits
map("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to left window" })
map("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to right window" })
map("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to lower window" })
map("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to upper window" })

-- ToggleTerm
map({ "n", "t" }, "<c-/>", "<cmd>ToggleTerm<CR>", { desc = "Toggle Terminal" })

-- Snacks.nvim
-- Top Pickers & Explorer
map("n", "<leader><space>", function() Snacks.picker.smart() end, { desc = "Smart Find Files" })
map("n", "<leader>,", function() Snacks.picker.buffers() end, { desc = "Buffers" })
map("n", "<leader>/", function() Snacks.picker.grep() end, { desc = "Grep" })
map("n", "<leader>:", function() Snacks.picker.command_history() end, { desc = "Command History" })
map("n", "<leader>n", function() Snacks.picker.notifications() end, { desc = "Notification History" })
map("n", "<leader>e", function() Snacks.explorer() end, { desc = "File Explorer" })

-- find
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
map(
	"n",
	"<leader>fc",
	function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end,
	{ desc = "Find Config File" }
)
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find Files" })
map("n", "<leader>fg", function() Snacks.picker.git_files() end, { desc = "Find Git Files" })
map("n", "<leader>fp", function() Snacks.picker.projects() end, { desc = "Projects" })
map("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Recent" })

-- git
map("n", "<leader>gb", function() Snacks.picker.git_branches() end, { desc = "Git Branches" })
map("n", "<leader>gl", function() Snacks.picker.git_log() end, { desc = "Git Log" })
map("n", "<leader>gL", function() Snacks.picker.git_log_line() end, { desc = "Git Log Line" })
map("n", "<leader>gs", function() Snacks.picker.git_status() end, { desc = "Git Status" })
map("n", "<leader>gS", function() Snacks.picker.git_stash() end, { desc = "Git Stash" })
map("n", "<leader>gd", function() Snacks.picker.git_diff() end, { desc = "Git Diff (Hunks)" })
map("n", "<leader>gf", function() Snacks.picker.git_log_file() end, { desc = "Git Log File" })

-- gh
map("n", "<leader>gi", function() Snacks.picker.gh_issue() end, { desc = "GitHub Issues (open)" })
map("n", "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, { desc = "GitHub Issues (all)" })
map("n", "<leader>gp", function() Snacks.picker.gh_pr() end, { desc = "GitHub Pull Requests (open)" })
map("n", "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, { desc = "GitHub Pull Requests (all)" })

-- Grep
map("n", "<leader>sb", function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
map("n", "<leader>sB", function() Snacks.picker.grep_buffers() end, { desc = "Grep Open Buffers" })
map("n", "<leader>sg", function() Snacks.picker.grep() end, { desc = "Grep" })
map({ "n", "x" }, "<leader>sw", function() Snacks.picker.grep_word() end, { desc = "Visual selection or word" })

-- search
map("n", '<leader>s"', function() Snacks.picker.registers() end, { desc = "Registers" })
map("n", "<leader>s/", function() Snacks.picker.search_history() end, { desc = "Search History" })
map("n", "<leader>sa", function() Snacks.picker.autocmds() end, { desc = "Autocmds" })
map("n", "<leader>sc", function() Snacks.picker.command_history() end, { desc = "Command History" })
map("n", "<leader>sC", function() Snacks.picker.commands() end, { desc = "Commands" })
map("n", "<leader>sd", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
map("n", "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, { desc = "Buffer Diagnostics" })
map("n", "<leader>sh", function() Snacks.picker.help() end, { desc = "Help Pages" })
map("n", "<leader>sH", function() Snacks.picker.highlights() end, { desc = "Highlights" })
map("n", "<leader>si", function() Snacks.picker.icons() end, { desc = "Icons" })
map("n", "<leader>sj", function() Snacks.picker.jumps() end, { desc = "Jumps" })
map("n", "<leader>sk", function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
map("n", "<leader>sl", function() Snacks.picker.loclist() end, { desc = "Location List" })
map("n", "<leader>sm", function() Snacks.picker.marks() end, { desc = "Marks" })
map("n", "<leader>sM", function() Snacks.picker.man() end, { desc = "Man Pages" })
map("n", "<leader>sp", function() Snacks.picker.lazy() end, { desc = "Search for Plugin Spec" })
map("n", "<leader>sq", function() Snacks.picker.qflist() end, { desc = "Quickfix List" })
map("n", "<leader>sR", function() Snacks.picker.resume() end, { desc = "Resume" })
map("n", "<leader>su", function() Snacks.picker.undo() end, { desc = "Undo History" })

-- LSP
map("n", "gd", function() Snacks.picker.lsp_definitions() end, { desc = "Goto Definition" })
map("n", "gD", function() Snacks.picker.lsp_declarations() end, { desc = "Goto Declaration" })
map("n", "gr", function() Snacks.picker.lsp_references() end, { nowait = true, desc = "References" })
map("n", "gI", function() Snacks.picker.lsp_implementations() end, { desc = "Goto Implementation" })
map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto T[y]pe Definition" })
map("n", "gai", function() Snacks.picker.lsp_incoming_calls() end, { desc = "C[a]lls Incoming" })
map("n", "gao", function() Snacks.picker.lsp_outgoing_calls() end, { desc = "C[a]lls Outgoing" })
map("n", "<leader>ss", function() Snacks.picker.lsp_symbols() end, { desc = "LSP Symbols" })
map("n", "<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, { desc = "LSP Workspace Symbols" })

-- Other
map("n", "<leader>n", function() Snacks.notifier.show_history() end, { desc = "Notification History" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete Buffer" })
map("n", "<leader>cR", function() Snacks.rename.rename_file() end, { desc = "Rename File" })
map({ "n", "v" }, "<leader>gB", function() Snacks.gitbrowse() end, { desc = "Git Browse" })
map("n", "<leader>lg", function() Snacks.lazygit() end, { desc = "Lazygit" })
map("n", "<leader>un", function() Snacks.notifier.hide() end, { desc = "Dismiss All Notifications" })
map({ "n", "t" }, "]]", function() Snacks.words.jump(vim.v.count1) end, { desc = "Next Reference" })
map({ "n", "t" }, "[[", function() Snacks.words.jump(-vim.v.count1) end, { desc = "Prev Reference" })

-- Debugger
map("n", "<F5>", function() require("dap").continue() end, { desc = "Debug: Start/Continue" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "Debug: Step Over" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "Debug: Step Into" })
map("n", "<F12>", function() require("dap").step_out() end, { desc = "Debug: Step Out" })
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Debug: Toggle Breakpoint" })
map(
	"n",
	"<leader>dB",
	function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end,
	{ desc = "Debug: Conditional Breakpoint" }
)
map("n", "<leader>dc", function() require("dap").continue() end, { desc = "Debug: Start/Continue" })
map("n", "<leader>dl", function() require("dap").run_last() end, { desc = "Debug: Run Last" })
map("n", "<leader>dr", function() require("dap").repl.toggle() end, { desc = "Debug: Toggle REPL" })
map("n", "<leader>dt", function() require("dap").terminate() end, { desc = "Debug: Terminate" })
map("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Debug: Toggle UI" })
map({ "n", "v" }, "<leader>de", function() require("dapui").eval() end, { desc = "Debug: Eval" })

-- Xcode
map("n", "<leader>xX", "<cmd>XcodebuildPicker<CR>", { desc = "Xcode: Show All Actions" })
map("n", "<leader>xs", "<cmd>XcodebuildSetup<CR>", { desc = "Xcode: Setup Project" })
map("n", "<leader>xS", "<cmd>XcodebuildSelectScheme<CR>", { desc = "Xcode: Select Scheme" })
map("n", "<leader>xd", "<cmd>XcodebuildSelectDevice<CR>", { desc = "Xcode: Select Device" })
map("n", "<leader>xb", "<cmd>XcodebuildBuild<CR>", { desc = "Xcode: Build" })
map("n", "<leader>xB", "<cmd>XcodebuildBuildForTesting<CR>", { desc = "Xcode: Build For Testing" })
map("n", "<leader>xr", "<cmd>XcodebuildBuildRun<CR>", { desc = "Xcode: Build & Run" })
map("n", "<leader>xc", "<cmd>XcodebuildCancel<CR>", { desc = "Xcode: Cancel" })
map("n", "<leader>xl", "<cmd>XcodebuildToggleLogs<CR>", { desc = "Xcode: Toggle Logs" })
map("n", "<leader>xo", "<cmd>XcodebuildOpenInXcode<CR>", { desc = "Xcode: Open in Xcode" })
map("n", "<leader>xt", "<cmd>XcodebuildTest<CR>", { desc = "Xcode: Run Tests" })
map("v", "<leader>xt", "<cmd>XcodebuildTestSelected<CR>", { desc = "Xcode: Run Selected Tests" })
map("n", "<leader>xT", "<cmd>XcodebuildTestClass<CR>", { desc = "Xcode: Run Test Class" })
map("n", "<leader>xn", "<cmd>XcodebuildTestNearest<CR>", { desc = "Xcode: Run Nearest Test" })
map("n", "<leader>xf", "<cmd>XcodebuildTestFailing<CR>", { desc = "Xcode: Rerun Failing Tests" })
map("n", "<leader>xe", "<cmd>XcodebuildTestExplorerToggle<CR>", { desc = "Xcode: Toggle Test Explorer" })
map("n", "<leader>xC", "<cmd>XcodebuildToggleCodeCoverage<CR>", { desc = "Xcode: Toggle Code Coverage" })
map("n", "<leader>xR", "<cmd>XcodebuildShowCodeCoverageReport<CR>", { desc = "Xcode: Coverage Report" })
map("n", "<leader>xp", "<cmd>XcodebuildProjectManager<CR>", { desc = "Xcode: Project Manager" })
map("n", "<leader>xa", "<cmd>XcodebuildCodeActions<CR>", { desc = "Xcode: Code Actions" })
map("n", "<leader>xq", "<cmd>XcodebuildQuickfixLine<CR>", { desc = "Xcode: Quickfix Line" })
map("n", "<leader>xP", "<cmd>XcodebuildPreviewToggle<CR>", { desc = "Xcode: Toggle Preview" })
map("n", "<leader>xD", "<cmd>XcodebuildBuildDebug<CR>", { desc = "Xcode: Build & Debug" })
map("n", "<leader>xA", "<cmd>XcodebuildAttachDebugger<CR>", { desc = "Xcode: Attach Debugger" })
