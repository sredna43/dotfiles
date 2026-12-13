return {
	"stevearc/conform.nvim",
	commit = "619363c",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>ff",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = "",
			desc = "[F]ormat Buffer",
		},
		{
			"<leader>fd",
			function()
				vim.g.disable_autoformat = true
			end,
			mode = "n",
			desc = "[F]ormat [D]isable",
		},
		{
			"<leader>fe",
			function()
				vim.g.disable_autoformat = false
			end,
			mode = "n",
			desc = "[F]ormat [E]nable",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			rust = { "rustfmt" },
			json = { "prettierd", "prettier", stop_after_first = true },
			javascript = { "prettier", "prettierd", stop_after_first = false },
			typescript = { "prettier", "prettierd", stop_after_first = false },
			astro = { "prettier", "prettierd", stop_after_first = false },
			kotlin = { "intellij" },
			yaml = { "prettierd", stop_after_first = true },
		},
		formatters = {
			intellij = {
				command = "idea",
				args = { "format", "-r", "$FILENAME" },
				stdin = false
			}
		},
		notify_on_error = true,
		format_on_save = function(bufnr)
			local ft = vim.bo[bufnr].filetype
			local disabled_filetypes = { "kotlin" }
			if vim.g.disable_autoformat or vim.tbl_contains(disabled_filetypes, ft) then
				return
			end
			return { timeout_ms = 15000, lsp_format = "fallback" }
		end,
	},
}
