return {
	"greggh/claude-code.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	cmd = { "ClaudeCode", "ClaudeCodeContinue", "ClaudeCodeResume", "ClaudeCodeVerbose" },
	opts = {
		window = {
			position = "botright vsplit",
			split_ratio = 0.4,
		},
		keymaps = {
			toggle = {
				normal = false,
				terminal = false,
				variants = {
					continue = false,
					verbose = false,
				},
			},
		},
	},
}
