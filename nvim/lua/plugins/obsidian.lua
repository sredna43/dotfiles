local local_config = require("../config/local")

return {
	"obsidian-nvim/obsidian.nvim",
	tag = "v3.16.5",
	enabled = local_config.obsidian_vault ~= "",
	version = "*",
	lazy = true,
	ft = "markdown",
	-- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
	-- event = {
	--   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
	--   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
	--   -- refer to `:h file-pattern` for more examples
	--   "BufReadPre path/to/my-vault/*.md",
	--   "BufNewFile path/to/my-vault/*.md",
	-- },
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	opts = {
		legacy_commands = false,
		ui = { enable = false },
		workspaces = {
			{
				name = "personal",
				path = local_config.obsidian_vault,
			},
		},
	},
}
