return {
	"stevearc/oil.nvim",
	tag = "v2.16.0",
	dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	lazy = false,
	config = function()
		local group = vim.api.nvim_create_augroup("OilCompactFolders", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = "oil",
			callback = function(event)
				local function navigateDeeper()
					if vim.fn.line("$") <= 2 then
						vim.cmd("norm! G")
						require("oil").select()
						vim.defer_fn(function()
							navigateDeeper()
						end, 50)
					elseif vim.api.nvim_win_get_cursor(0)[1] > 1 then
						require("oil").select()
						vim.defer_fn(function()
							navigateDeeper()
						end, 50)
					end
				end

				vim.keymap.set("n", "<leader><cr>", function()
					navigateDeeper()
				end, { buffer = event.buf })
			end,
		})
		require('oil').setup({
			default_file_explorer = true,
			view_options = {
				show_hidden = true,
			},
			keymaps = {
				["P"] = { "actions.preview", mode = "n" },
				["C"] = { "actions.close", mode = "n" }
			}
		})
	end
}
