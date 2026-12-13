return {
	"NickvanDyke/opencode.nvim",
	dependencies = {
		{
			"folke/snacks.nvim",
			opts = {
				input = {
					enabled = true
				},
				picker = {
					enabled = true,
					win = {
						input = {
							keys = {
								["<a-o>"] = "opencode_send", mode = { "n", "i" }
							}
						}
					},
				},
				terminal = { enabled = true }
			}
		},
	},
	config = function()
		vim.g.opencode_opts = {
			server = {
				start = function()
					require("snacks.terminal").open("dayton opencode", {
						win = {
							position = "right",
							enter = false
						}
					})
				end,
			},
		}
	end,
}
