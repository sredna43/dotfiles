return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
	init = function()
		vim.treesitter.language.register("markdown", "AgenticChat")
	end,
	opts = {
		on = {
			attach = function(ctx)
				if vim.bo[ctx.buf].filetype ~= "AgenticChat" then
					return
				end

				-- Agentic streams into an unfocused buffer, where TextChanged may not fire.
				local pending = false
				vim.api.nvim_buf_attach(ctx.buf, false, {
					on_lines = function(_, buf)
						if pending then
							return
						end
						pending = true
						vim.defer_fn(function()
							pending = false
							if vim.api.nvim_buf_is_valid(buf) and require("render-markdown").get(buf) then
								require("render-markdown").render({ buf = buf })
							end
						end, 100)
					end,
				})
			end,
		},
		completions = {
			lsp = {
				enabled = true,
			},
		},
		file_types = { "markdown", "markdown.mdx", "AgenticChat", "md" },
	},
}
