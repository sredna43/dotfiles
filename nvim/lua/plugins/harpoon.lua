return {
	"ThePrimeagen/harpoon",
	commit = "87b1a35",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
	config = function()
		local harpoon = require("harpoon")
		harpoon.setup()
		local conf = require("telescope.config").values

		local function toggle_telescope(harpoon_files)
			local file_paths = {}
			for _, item in ipairs(harpoon_files.items) do
				table.insert(file_paths, item.value)
			end

			require("telescope.pickers")
				.new({}, {
					prompt_title = "Harpoon",
					finder = require("telescope.finders").new_table({
						results = file_paths,
					}),
					previewer = conf.file_previewer({}),
					sorter = conf.generic_sorter({}),
				})
				:find()
		end

		-- I don't want the toggle_telescope function living in the keymaps file.
		vim.keymap.set("n", "<leader>hh", function()
			toggle_telescope(harpoon:list())
		end, { desc = "Open [H]arpoon in Telescope" })
		vim.keymap.set("n", "<leader>h<leader>", function()
			toggle_telescope(harpoon:list())
		end, { desc = "Open [H]arpoon in Telescope" })
	end,
}
