return {
	enabled = false,
	"zbirenbaum/copilot.lua",
	commit = "7df55b2",
	cmd = "Copilot",
	event = "InsertEnter",
	opts = {
		suggestion = { enabled = false },
		panel = { enabled = false },
		filetypes = {
			markdown = true,
			help = true,
		},
	},
}
