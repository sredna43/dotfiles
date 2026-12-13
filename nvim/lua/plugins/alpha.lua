return {
	"goolord/alpha-nvim",
	commit = "6c6a89d",
	dependencies = { "nvim-mini/mini.icons" },
	config = function()
		local theme = require("alpha.themes.startify")
		require("alpha").setup(theme.config)
	end,
}
