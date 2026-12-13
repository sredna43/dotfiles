return {
	"afreakk/unimpaired-which-key.nvim",
	commit = "c35f413",
	dependencies = { "tpope/vim-unimpaired" },
	config = function()
		local wk = require("which-key")
		wk.add(require("unimpaired-which-key"))
	end
}
