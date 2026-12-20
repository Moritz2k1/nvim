return {
	"wojciech-kulik/xcodebuild.nvim",
	dependencies = {
		"folke/snacks.nvim",
		"MunifTanjim/nui.nvim",
		"mfussenegger/nvim-dap",
	},
	ft = "swift",
	cmd = {
		"XcodebuildPicker",
		"XcodebuildSetup",
		"XcodebuildSelectScheme",
		"XcodebuildSelectDevice",
		"XcodebuildBuild",
		"XcodebuildBuildForTesting",
		"XcodebuildBuildRun",
		"XcodebuildCancel",
		"XcodebuildToggleLogs",
		"XcodebuildOpenInXcode",
		"XcodebuildTest",
		"XcodebuildTestClass",
		"XcodebuildTestNearest",
		"XcodebuildTestSelected",
		"XcodebuildTestFailing",
		"XcodebuildTestExplorerToggle",
		"XcodebuildToggleCodeCoverage",
		"XcodebuildShowCodeCoverageReport",
		"XcodebuildProjectManager",
		"XcodebuildCodeActions",
		"XcodebuildQuickfixLine",
		"XcodebuildPreviewToggle",
		"XcodebuildBuildDebug",
		"XcodebuildAttachDebugger",
	},
	config = function()
		require("xcodebuild").setup({})

		local dap = require("dap")
		local existing = dap.configurations.swift or {}
		require("xcodebuild.integrations.dap").setup()
		vim.list_extend(dap.configurations.swift, existing)
	end,
}
