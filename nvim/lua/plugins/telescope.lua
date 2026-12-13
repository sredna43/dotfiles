return {
	"nvim-telescope/telescope.nvim",
	commit = "427b576",
	event = "VimEnter",
	branch = "master",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		"nvim-telescope/telescope-ui-select.nvim",
		{ "nvim-mini/mini.icons",                     enabled = vim.g.have_nerd_font },
		"andrew-george/telescope-themes",
	},
	config = function()
		require("telescope").setup({
			pickers = {
				find_files = {
					hidden = false,
				},
			},
			extensions = {
				fzf = {},
				["ui-select"] = {
					require("telescope.themes").get_dropdown(),
				},
				themes = {
					enable_live_preview = true,
					persist = {
						enabled = true,
						path = vim.fn.stdpath("config") .. "/lua/config/theme.lua",
					},
					light_themes = {
						ignore = true,
						keywords = { "light", "day", "latte", "lotus" },
					},
					mappings = { down = "<C-n>", up = "<C-p>" },
				},
			},
		})

		require("telescope").load_extension("fzf")
		require("telescope").load_extension("ui-select")
		require("telescope").load_extension("themes")
	end,
}
