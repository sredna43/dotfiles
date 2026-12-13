return {
	"saghen/blink.cmp",
	tag = "v1.10.2",
	dependencies = {
		"rafamadriz/friendly-snippets",
		"fang2hou/blink-copilot",
		"saghen/blink.compat",
		"nvim-tree/nvim-web-devicons",
		"onsails/lspkind.nvim",
		-- "giuxtaposition/blink-cmp-copilot",
	},
	version = "1.*",
	opts = {
		-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
		-- 'super-tab' for mappings similar to vscode (tab to accept)
		-- 'enter' for enter to accept
		-- 'none' for no mappings
		--
		-- All presets have the following mappings:
		-- C-space: Open menu or open docs if already open
		-- C-n/C-p or Up/Down: Select next/previous item
		-- C-e: Hide menu
		-- C-k: Toggle signature help (if signature.enabled = true)
		--
		-- See :h blink-cmp-config-keymap for defining your own keymap
		keymap = {
			preset = "default",
		},

		completion = {
			menu = {
				draw = {
					components = {
						kind_icon = {
							text = function(ctx)
								local icon = ctx.kind_icon
								local kind = ctx.kind
								local source = ctx.source_name
								if vim.tbl_contains({ "Path" }, ctx.source_name) then
									local dev_icon, _ = require("nvim-web-devicons").get_icon(ctx.label)
									if dev_icon then
										icon = dev_icon
									end
								else
									icon = require("lspkind").symbol_map[ctx.kind] or ctx.kind_icon
								end

								return icon .. ctx.icon_gap .. " [" .. source .. "] " .. "(" .. kind .. ") "
							end,

							-- Optionally, use the highlight groups from nvim-web-devicons
							-- You can also add the same function for `kind.highlight` if you want to
							-- keep the highlight groups in sync with the icons.
							highlight = function(ctx)
								local hl = ctx.kind_hl
								if vim.tbl_contains({ "Path" }, ctx.source_name) then
									local dev_icon, dev_hl = require("nvim-web-devicons").get_icon(ctx.label)
									if dev_icon then
										hl = dev_hl
									end
								end
								return hl
							end,
						},
					},
				},
			},
			ghost_text = {
				enabled = true,
				show_without_selection = false,
				show_with_selection = true,
				show_with_menu = false,
				show_without_menu = false,
			},
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 50,
				window = { max_width = 200, border = "padded", max_height = 100 },
			},
			trigger = { show_on_backspace = false, show_on_insert = false },
		},

		-- Default list of enabled providers defined so that you can extend it
		-- elsewhere in your config, without redefining it, due to `opts_extend`
		sources = {
			default = { "lsp", "path", "snippets", "buffer", "copilot" },
			providers = {
				lsp = {
					score_offset = 100,
				},
				copilot = {
					name = "Copilot",
					module = "blink-copilot",
					-- module = "blink-cmp-copilot",
					score_offset = 102,
					async = true,
					opts = {
						max_completions = 2,
					},
					-- transform_items = function(_, items)
					-- 	local CompletionItemKind = require("blink.cmp.types").CompletionItemKind
					-- 	local kind_idx = #CompletionItemKind + 1
					-- 	CompletionItemKind[kind_idx] = "Copilot"
					-- 	for _, item in ipairs(items) do
					-- 		item.kind = kind_idx
					-- 	end
					-- 	return items
					-- end,
				},
				path = {
					score_offset = 12,
				},
				snippets = {
					score_offset = 11,
				},
				buffer = {
					score_offset = 1,
				},
			},
		},

		appearance = {
			-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
			-- Adjusts spacing to ensure icons are aligned
			nerd_font_variant = "mono",
			kind_icons = {
				Copilot = "",
				Text = "󰉿",
				Method = "󰊕",
				Function = "󰊕",
				Constructor = "󰒓",

				Field = "󰜢",
				Variable = "󰆦",
				Property = "󰖷",

				Class = "󱡠",
				Interface = "󱡠",
				Struct = "󱡠",
				Module = "󰅩",

				Unit = "󰪚",
				Value = "󰦨",
				Enum = "󰦨",
				EnumMember = "󰦨",

				Keyword = "󰻾",
				Constant = "󰏿",

				Snippet = "󱄽",
				Color = "󰏘",
				File = "󰈔",
				Reference = "󰬲",
				Folder = "󰉋",
				Event = "󱐋",
				Operator = "󰪚",
				TypeParameter = "󰬛",
			},
		},
	},

	-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
	-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
	-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
	--
	-- See the fuzzy documentation for more information
	fuzzy = { implementation = "prefer_rust_with_warning" },
	opts_extend = { "sources.default" },
}
