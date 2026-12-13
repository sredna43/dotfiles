return {
	"nvim-neo-tree/neo-tree.nvim",
	tag = "3.41.0",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-mini/mini.icons",
	},
	lazy = false,
	keys = {
		{ "\\",         ":Neotree reveal<CR>",                   desc = "NeoTree reveal",  silent = true },
		{ "|",          ":Neotree buffers<CR>",                  desc = "NeoTree buffers", silent = true },
		{ "<leader>\\", ":Neotree git_status git_base=main<CR>", desc = "NeoTree git",     silent = true },
	},
	opts = {
		event_handlers = {
			{
				event = "neo_tree_buffer_enter",
				handler = function(arg)
					vim.cmd [[ setlocal relativenumber ]]
				end
			}
		},
		window = {
			adaptive_size = true,
			auto_expand_width = true,
			number = true,
			relativenumber = true,
		},
		close_if_last_window = true,
		popup_border_style = "",
		filesystem = {
			hijack_netrw_behavior = "disabled",
			window = {
				mappings = {
					["\\"] = "close_window",
				},
			},
		},
		git_status = {
			window = {
				mappings = {
					["<leader>\\"] = "close_window",
				},
			},
		},
		buffers = {
			window = {
				mappings = {
					["|"] = "close_window",
				},
			},
		},
		source_selector = {
			winbar = true
		}
	},
}
