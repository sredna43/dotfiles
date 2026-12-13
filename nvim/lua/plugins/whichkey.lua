return {
	"folke/which-key.nvim",
	commit = "3aab214",
	event = "VimEnter",
	opts = {
		delay = 0,
		icons = {
			mappings = vim.g.have_nerd_font,
		},
		spec = {
			{ "<leader>c", group = "[C]opilot / [C]onfigs" },
			{ "<leader>d", group = "[D]iffview" },
			{ "<leader>f", group = "[F]ormat" },
			{ "<leader>g", group = "[G]it" },
			{ "<leader>h", group = "[H]arpoon" },
			{ "<leader>j", group = "[J]ava Dev Tools" },
			{ "<leader>l", group = "[L]SP" },
			{ "<leader>o", group = "[O]pencode" },
			{ "<leader>R", group = "[R]est (Kulala HTTP)" },
			{ "<leader>s", group = "[S]earch" },
			{ "<leader>t", group = "[T]erminal" },
			{ "<leader>u", group = "[U]pdate" },
			{ "<leader>x", group = "[X]... Trouble?" },
		},
	},
}
