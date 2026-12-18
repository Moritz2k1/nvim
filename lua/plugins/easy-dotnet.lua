return {
	"GustavEikaas/easy-dotnet.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "mfussenegger/nvim-dap", "folke/snacks.nvim" },
	config = function()
		local dotnet = require("easy-dotnet")
		dotnet.setup({
			managed_terminal = {
				auto_hide = false,
				auto_hide_delay = 1000,
				mappings = {
					next_tab = { lhs = "<Tab>", desc = "Next terminal tab" },
					prev_tab = { lhs = "<S-Tab>", desc = "Previous terminal tab" },
					new_terminal = { lhs = "+", desc = "New user terminal" },
					close_terminal = { lhs = "X", desc = "Close current terminal tab" },
					hide_panel = { lhs = "q", desc = "Hide terminal panel" },
				},
			},
			-- Optional configuration for external terminals (matches nvim-dap structure)
			external_terminal = nil,
			projx_lsp = {
				enabled = true,
			},
			lsp = {
				enabled = true, -- Enable builtin roslyn lsp
				set_fold_expr = false,
				preload_roslyn = true, -- Start loading roslyn before any buffer is opened
				roslynator_enabled = true, -- Automatically enable roslynator analyzer
				easy_dotnet_analyzer_enabled = true, -- Enable roslyn analyzer from easy-dotnet-server
				easy_dotnet_extension_enabled = false, -- Needs to be true for enhanced_rename and create_type_from_usage
				enhanced_rename = false, -- auto rename file when renaming class
				create_type_from_usage = false, -- code action for creating class from unresolved symbol in a separate file
				restart_roslyn_on_branch_change = false, -- Restart Roslyn when Git HEAD changes
				auto_refresh_codelens = true,
				suggest_updates = true, -- Periodically suggest roslyn-language-server updates
				analyzer_assemblies = {}, -- Any additional roslyn analyzers you might use like SonarAnalyzer.CSharp
				auto_load_projects = false,
				daemon_mode = false,
				bulk_filewatcher_registrations = true,
				razor = {
					enabled = true,
					html = {
						enabled = true,
						cmd = nil, -- Auto-detect project node_modules/.bin/vscode-html-language-server, then PATH
						request_timeout = 5000,
					},
				},
				config = {},
				---@type "Critical" | "Debug" | "Error" | "Information" | "None" | "Trace" | "Warning"
				log_level = "Information", -- Roslyn language server log level
			},
			debugger = {
				-- Path to custom coreclr DAP adapter
				-- When set, this fully overrides `engine`; easy-dotnet-server uses this binary as-is.
				-- When nil, easy-dotnet-server falls back to its own bundled debugger selected by `engine`.
				bin_path = nil,
				-- Which bundled debugger to use when `bin_path` is nil.
				--   "netcoredbg" (default) — Samsung netcoredbg
				--   "dncdbg"               — viewizard/dncdbg (a fork of netcoredbg with a richer set of features)
				--   "sharpdbg"             — MattParkerDev/sharpdbg (a new debugger written in C#)
				engine = "netcoredbg",
				console = "integratedTerminal", -- Controls where the target app runs: "integratedTerminal" (Neovim buffer) or "externalTerminal" (OS window)
				apply_value_converters = true,
				auto_register_dap = true,
				-- Sample the debugged process' CPU/memory usage so the `easy-dotnet_cpu` and `easy-dotnet_mem`
				-- dapui widgets have data to draw. Set to false to turn sampling off and unregister the widgets.
				mem_cpu_usage = true,
				mappings = {
					open_variable_viewer = { lhs = "T", desc = "open variable viewer" },
				},
			},
			---@type easy-dotnet.TestRunner.Options
			test_runner = {
				auto_start_testrunner = true,
				hide_legend = false,
				-- Set to true when using neotest to avoid duplicate signs and conflicting buffer keymaps.
				neotest_integration = false,
				---@type "split" | "vsplit" | "float" | "buf"
				viewmode = "float",
				---@type number|nil
				vsplit_width = nil,
				---@type string|nil "topleft" | "topright"
				vsplit_pos = nil,
				icons = {
					passed = "",
					skipped = "",
					failed = "",
					success = "",
					reload = "",
					test = "",
					sln = "󰘐",
					project = "󰘐",
					dir = "",
					package = "",
					class = "",
					build_failed = "󰒡",
				},
				mappings = {
					run_test_from_buffer = { lhs = "<leader>r", desc = "run test from buffer" },
					run_all_tests_from_buffer = { lhs = "<leader>t", desc = "Run all tests in file" },
					get_build_errors = { lhs = "<leader>e", desc = "get build errors" },
					peek_stack_trace_from_buffer = { lhs = "<leader>p", desc = "peek stack trace from buffer" },
					debug_test_from_buffer = { lhs = "<leader>d", desc = "run test from buffer" },
					debug_test = { lhs = "<leader>d", desc = "debug test" },
					go_to_file = { lhs = "<leader>g", desc = "go to file" },
					run_all = { lhs = "<leader>R", desc = "run all tests" },
					run = { lhs = "<leader>r", desc = "run test" },
					peek_stacktrace = { lhs = "<leader>p", desc = "peek stacktrace of failed test" },
					expand = { lhs = "o", desc = "expand" },
					expand_node = { lhs = "E", desc = "expand node" },
					collapse_all = { lhs = "W", desc = "collapse all" },
					close = { lhs = "q", desc = "close testrunner" },
					refresh_testrunner = { lhs = "<C-r>", desc = "refresh testrunner" },
					cancel = { lhs = "<C-c>", desc = "cancel in-flight operation" },
					next_failure = { lhs = "]f", desc = "jump to next failing test" },
					prev_failure = { lhs = "[f", desc = "jump to previous failing test" },
				},
			},
			new = {
				project = {
					prefix = "sln", -- "sln" | "none"
				},
			},
			csproj_mappings = true,
			fsproj_mappings = true,
			enable_filetypes = true, -- appsettings/launchSettings/secrets.json as json5, .props as xml, .razor/.cshtml as razor
			auto_bootstrap_namespace = {
				--block_scoped, file_scoped
				type = "block_scoped",
				enabled = true,
				use_clipboard_json = {
					behavior = "prompt", --'auto' | 'prompt' | 'never',
					register = "+", -- which register to check
				},
			},
			server = {
				use_visual_studio = false, -- Set true for .NET Framework support on Windows
				---@type nil | "Off" | "Critical" | "Error" | "Warning" | "Information" | "Verbose" | "All"
				log_level = nil,
			},
			-- choose which picker to use with the plugin
			-- possible values are "telescope" | "fzf" | "snacks" | "basic"
			-- if no picker is specified, the plugin will determine
			-- the available one automatically with this priority:
			--  snacks -> fzf -> telescope ->  basic
			picker = "snacks",
			notifications = {
				--Set this to false if you have configured lualine to avoid double logging
				handler = function(start_event)
					local spinner = require("easy-dotnet.ui-modules.spinner").new()
					spinner:start_spinner(function() return start_event.job.name end)
					---@param finished_event easy-dotnet.Job.Event
					return function(finished_event)
						local result = finished_event.result --[[@as easy-dotnet.Job.Result]]
						spinner:stop_spinner(result.msg, result.level)
					end
				end,
			},
			diagnostics = {
				default_severity = "error",
				setqflist = false,
			},
			outdated = {
				mappings = {
					upgrade = { lhs = "<leader>pu", desc = "upgrade package under cursor" },
					upgrade_all = { lhs = "<leader>pa", desc = "upgrade all outdated packages" },
				},
			},
		})

		vim.api.nvim_create_autocmd("BufWritePost", {
			group = vim.api.nvim_create_augroup("easy-dotnet-attach-new-files", { clear = true }),
			pattern = { "*.cs", "*.razor" },
			callback = function(args)
				local buf = args.buf
				if #vim.lsp.get_clients({ name = "easy_dotnet", bufnr = buf }) > 0 then
					return
				end

				local uri = vim.uri.from_buf(buf)
				for _, client in ipairs(vim.lsp.get_clients({ name = "easy_dotnet" })) do
					client:notify("workspace/didChangeWatchedFiles", { changes = { { uri = uri, type = 1 } } })
				end

				vim.schedule(function()
					if vim.api.nvim_buf_is_valid(buf) then
						vim.api.nvim_exec_autocmds("FileType", { buffer = buf, modeline = false })
					end
				end)
			end,
		})
	end,
}
