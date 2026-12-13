return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
		presets = {
			bottom_search = false,
			command_palette = false,
		},
		messages = {
			enabled = true,
		},
		cmdline = {
			enabled = true,
			view = "cmdline",
		},
	},
	config = function(_, opts)
		if vim.g.neovide then
			vim.defer_fn(function()
				require("noice").setup(opts)
			end, 200)
		else
			require("noice").setup(opts)
		end
	end,
	dependencies = {
		"MunifTanjim/nui.nvim",
	},
}
