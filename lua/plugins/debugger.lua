return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"theHamsta/nvim-dap-virtual-text",
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")

		dapui.setup()
		require("nvim-dap-virtual-text").setup({})

		dap.listeners.before.attach.dapui_config = function() dapui.open() end
		dap.listeners.before.launch.dapui_config = function() dapui.open() end
		dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
		dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

		vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
		vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
		vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })

		dap.adapters.lldb = {
			type = "executable",
			command = vim.fn.trim(vim.fn.system("xcrun -f lldb-dap")),
			name = "lldb",
		}
		local lldb_config = {
			{
				name = "Launch",
				type = "lldb",
				request = "launch",
				program = function() return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file") end,
				args = function()
					local input = vim.fn.input("Args: ")
					return input == "" and {} or vim.split(input, " ", { trimempty = true })
				end,
				cwd = "${workspaceFolder}",
				stopOnEntry = false,
			},
			{
				name = "Attach to process",
				type = "lldb",
				request = "attach",
				pid = require("dap.utils").pick_process,
			},
		}
		dap.configurations.c = lldb_config
		dap.configurations.swift = lldb_config
	end,
}
