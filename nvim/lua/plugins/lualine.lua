return {
	"nvim-lualine/lualine.nvim",
	commit = "221ce6b",
	dependencies = { "nvim-mini/mini.icons" },
	config = function()
		local miniIcons = require("mini.icons")
		miniIcons.setup()
		miniIcons.mock_nvim_web_devicons()
		require("lualine").setup({
			options = {
				-- theme = "gruvbox",
				disabled_filetypes = {
					statusline = { 'AgenticChat', 'AgenticInput', 'AgenticCode', 'AgenticFiles', 'AgenticDiagnostics' },
					winbar = { 'AgenticChat', 'AgenticInput', 'AgenticCode', 'AgenticFiles', 'AgenticDiagnostics' },
				},
				theme = "ayu_mirage",
			},
			sections = {
				lualine_y = { "location", "progress" },
				lualine_z = {
					{
						require("opencode").statusline,
					},
				},
			},
		})
	end,
}
