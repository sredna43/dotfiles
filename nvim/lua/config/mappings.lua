-- Quickfix navigation
vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>")

-- Buffers
vim.keymap.set("n", "<leader>ba", "<cmd>%bd|e#|bd#<CR>", { desc = "Close all buffers except current" })
vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Close current buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>bp<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bn", "<cmd>bn<CR>", { desc = "Next buffer" })

-- Easy Escape
vim.keymap.set("i", "GP", "<Esc>")

-- Clear Highlights with <Esc> in normal mode
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Go back to Alpha dashboard
vim.keymap.set("n", "<leader>q", "<cmd>Alpha<CR>", { desc = "Go to dashboard" })

-- TIP: Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')

--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })
vim.keymap.set("n", "<leader>sF", builtin.find_files, { desc = "[S]earch non-hidden [F]iles" })
vim.keymap.set("n", "<leader>sf", function()
	builtin.find_files({ hidden = true })
end, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
vim.keymap.set("n", "<leader>st", builtin.git_files, { desc = "[S]earch [T]racked files" })
vim.keymap.set("n", "<leader>sc", builtin.git_status, { desc = "[S]earch Git [C]hanges" })
vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
vim.keymap.set("n", "<leader>s.", builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })

-- Slightly advanced example of overriding default behavior and theme
vim.keymap.set("n", "<leader>/", function()
	-- You can pass additional configuration to Telescope to change the theme, layout, etc.
	builtin.current_buffer_fuzzy_find()
end, { desc = "[/] Fuzzily search in current buffer" })

-- It's also possible to pass additional configuration options.
--  See `:help telescope.builtin.live_grep()` for information about particular keys
vim.keymap.set("n", "<leader>s/", function()
	builtin.live_grep({
		grep_open_files = true,
		prompt_title = "Live Grep in Open Files",
	})
end, { desc = "[S]earch [/] in Open Files" })

-- Search all files, including hidden ones
vim.keymap.set("n", "<leader>sa", function()
	builtin.find_files({ hidden = true })
end, { desc = "[S]earch [A]ll files" })

-- Shortcut for searching your Neovim configuration files
vim.keymap.set("n", "<leader>sn", function()
	builtin.find_files({ cwd = vim.fn.stdpath("config"), hidden = false })
end, { desc = "[S]earch [N]eovim files" })

-- Search for nvim packages
vim.keymap.set("n", "<leader>sp", function()
	builtin.find_files({ cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy") })
end, { desc = "[S]earch [P]ackage files" })

-- LSP Rename
vim.keymap.set("n", "<leader>ln", vim.lsp.buf.rename, { desc = "[L]SP Re[N]ame" })

-- Search for LSP Definitions
vim.keymap.set("n", "<leader>ld", function()
	builtin.lsp_definitions(require("telescope.themes").get_cursor({}))
end, { desc = "[L]sp [D]efinition" })

-- Search for LSP References
vim.keymap.set("n", "<leader>lr", function()
	builtin.lsp_references({ layout_config = { width = 0.7 } }, require("telescope.themes").get_cursor({}))
end, { desc = "[L]sp [R]eferences" })

-- Search for LSP Implementation
vim.keymap.set("n", "<leader>li", function()
	builtin.lsp_implementations(require("telescope.themes").get_cursor({}))
end, { desc = "[L]sp [I]mplementation" })

-- Search for LSP Document Symbols
vim.keymap.set("n", "<leader>ls", function()
	builtin.lsp_document_symbols(require("telescope.themes").get_cursor({}))
end, { desc = "[L]sp Document [S]ymbols" })

-- Search for LSP Workspace Symbols
vim.keymap.set("n", "<leader>lw", function()
	builtin.lsp_dynamic_workspace_symbols(require("telescope.themes").get_cursor({}))
end, { desc = "[L]sp [W]orkspace Symbols" })

-- Search for LSP Type Definition
vim.keymap.set("n", "<leader>lt", function()
	builtin.lsp_type_definitions(require("telescope.themes").get_cursor({}))
end, { desc = "[L]sp [T]ype Definition" })

-- Telescope Theme Picker
vim.keymap.set("n", "<leader>ct", ":Telescope themes<CR>", { noremap = true, silent = true, desc = "[C]hange [T]heme" })

-- Oil
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open oil in parent directory" })
vim.keymap.set("n", "_", "<CMD>Oil --float<CR>", { desc = "Open oil in parent directory" })

-- Copilot
vim.keymap.set("i", "<C-y>", 'copilot#Accept("")', {
	expr = true,
	replace_keycodes = false,
})
-- vim.keymap.set('i', '<C-\\>', '<Plug>(copilot-suggest)')
vim.keymap.set("n", "<leader>ce", "<cmd>Copilot enable<cr>", { desc = "[C]opilot [E]nable" })
vim.keymap.set("n", "<leader>cd", "<cmd>Copilot disable<cr>", { desc = "[C]opilot [D]isable" })
vim.keymap.set("n", "<leader>cm", "<cmd>Copilot model<cr>", { desc = "[C]opilot [M]odel" })

-- Updates
vim.keymap.set("n", "<leader>ul", "<cmd>Lazy update<cr>", { desc = "[U]pdate [L]azy packages" })
vim.keymap.set("n", "<leader>um", "<cmd>MasonUpdate<cr>", { desc = "[U]pdate [M]ason LSPs" })

-- Snacks Terminal
vim.keymap.set("n", "<leader>tb", function()
	require("snacks.terminal").open()
end, { desc = "[T]erminal [B]ottom" })
vim.keymap.set("n", "<leader>tr", function()
	require("snacks.terminal").open(nil, { win = { position = "right" } })
end, { desc = "[T]erminal [R]ight" })

-- Floaterm
vim.keymap.set(
	"n",
	"<leader>tt",
	"<cmd>FloatermNew --height=0.95 --width=0.75<cr>",
	{ desc = "New Floating [T]erminal" }
)
vim.keymap.set(
	"n",
	"<leader>tg",
	"<cmd>FloatermNew --height=0.95 --width=0.95 lazygit<cr>",
	{ desc = "Floating [T]erminal for Lazy[G]it" }
)
vim.keymap.set(
	"n",
	"<leader>td",
	"<cmd>FloatermNew --height=0.95 --width=0.95 dotenvx run -f ~/.env -- lazysql<cr>",
	{ desc = "Floating [T]erminal for [D]atabase" }
)
vim.keymap.set("n", "<leader>th", "<cmd>FloatermHide<cr>", { desc = "[T]erminal [H]ide" })
vim.keymap.set("n", "<leader>ts", "<cmd>FloatermToggle<cr>", { desc = "[T]erminal [S]how" })
vim.keymap.set("n", "<leader>tk", "<cmd>FloatermKill<cr>", { desc = "[T]erminal [K]ill" })
vim.keymap.set("t", "TH", "<C-\\><C-n><cmd>FloatermHide<cr>", { desc = "Hide terminal mode" })
vim.keymap.set("t", "TK", "<C-\\><C-n><cmd>FloatermKill<cr>", { desc = "Exit terminal mode" })
vim.keymap.set("t", "GP", "<C-\\><C-n>", { desc = "Escape from terminal input" })

-- Git
vim.keymap.set("n", "<leader>ga", "<cmd>Git add .<cr>", { desc = "[G]it [A]dd All" })
vim.keymap.set("n", "<leader>gs", "<cmd>Git status<cr>", { desc = "[G]it [S]tatus" })
vim.keymap.set("n", "<leader>gp", "<cmd>Git push<cr>", { desc = "[G]it [P]ush" })

-- Suda
vim.keymap.set("n", "<leader>w", "<cmd>SudaWrite<cr>", { desc = "Suda [W]rite" })

-- Treesitter Textobjects
vim.keymap.set({ "x", "o" }, "am", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
end, { desc = "Function Outer" })
vim.keymap.set({ "x", "o" }, "im", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
end, { desc = "Function Inner" })
vim.keymap.set({ "x", "o" }, "ac", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
end, { desc = "Class Outer" })
vim.keymap.set({ "x", "o" }, "ic", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
end, { desc = "Class Inner" })
vim.keymap.set({ "x", "o" }, "as", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
end, { desc = "Local Scope" })
vim.keymap.set({ "x", "o" }, "aa", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@parameter.inner")
end, { desc = "Parameter Inner" })
vim.keymap.set({ "x", "o" }, "ia", function()
	require("nvim-treesitter-textobjects.select").select_textobject("@parameter.outer")
end, { desc = "Parameter Outer" })
vim.keymap.set("n", "<leader>sa", function()
	require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
end, { desc = "Treesitter Swap Next" })
vim.keymap.set("n", "<leader>sA", function()
	require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.outer")
end, { desc = "Treesitter Swap Previous" })

-- Agentic
vim.keymap.set({ "n", "v" }, "<leader>aa", function()
	require("agentic").open({ auto_add_to_context = false })
end, { desc = "[A]gent [A]sk" })
vim.keymap.set({ "n", "v", "x" }, "<leader>at", function()
	require("agentic").toggle({ focus_prompt = false })
end, { desc = "[A]gent [T]oggle" })
vim.keymap.set({ "n" }, "<leader>af", function()
	require("agentic").add_file({ focus_prompt = false })
end, { desc = "[A]gent Add [F]ile" })
vim.keymap.set("n", "<leader>ai", function()
	vim.cmd.normal({ "V", bang = true })
	require("agentic").add_selection()
end, { desc = "[A]gent [I]nline" })
vim.keymap.set("x", "<leader>ai", function()
	require("agentic").add_selection()
end, { desc = "[A]gent [I]nline" })
vim.keymap.set({ "v" }, "<leader>ai", function()
	require("agentic").add_selection()
end, { desc = "[A]gent [I]nline" })
vim.keymap.set({ "v" }, "<leader>ar", function()
	require("agentic").add_selection()
end, { desc = "[A]gent [R]ange" })
vim.keymap.set({ "n", "v" }, "<leader>an", function()
	require("agentic").new_session({ focus_prompt = false })
end, { desc = "[A]gent [N]ew Session" })
vim.keymap.set({ "n", "v" }, "<leader>ax", function()
	require("agentic").destroy_session()
end, { desc = "[A]gent e[X]it" })
vim.keymap.set({ "n", "v" }, "<leader>a<Esc>", function()
	require("agentic").stop_generation()
end, { desc = "[A]gent Stop Generation" })
vim.keymap.set({ "n", "v" }, "<leader>oa", function()
	require("agentic").open({ auto_add_to_context = false })
end, { desc = "[A]gent [A]sk" })
vim.keymap.set({ "n", "v", "x" }, "<leader>ot", function()
	require("agentic").toggle({ focus_prompt = false })
end, { desc = "[A]gent [T]oggle" })
vim.keymap.set({ "n" }, "<leader>of", function()
	require("agentic").add_file({ focus_prompt = false })
end, { desc = "[A]gent Add [F]ile" })
vim.keymap.set("n", "<leader>oi", function()
	vim.cmd.normal({ "V", bang = true })
	require("agentic").add_selection()
end, { desc = "[A]gent [I]nline" })
vim.keymap.set("x", "<leader>oi", function()
	require("agentic").add_selection()
end, { desc = "[A]gent [I]nline" })
vim.keymap.set({ "v" }, "<leader>oi", function()
	require("agentic").add_selection()
end, { desc = "[A]gent [I]nline" })
vim.keymap.set({ "v" }, "<leader>or", function()
	require("agentic").add_selection()
end, { desc = "[A]gent [R]ange" })
vim.keymap.set({ "n", "v" }, "<leader>on", function()
	require("agentic").new_session({ focus_prompt = false })
end, { desc = "[A]gent [N]ew Session" })
vim.keymap.set({ "n", "v" }, "<leader>ox", function()
	require("agentic").destroy_session()
end, { desc = "[A]gent e[X]it" })
vim.keymap.set({ "n", "v" }, "<leader>o<Esc>", function()
	require("agentic").stop_generation()
end, { desc = "[A]gent Stop Generation" })

-- opencode
-- vim.keymap.set({ "n", "x" }, "<leader>oo", function()
-- 	require("opencode").select()
-- end, { desc = "[O]pencode [S]ession Select" })
-- vim.keymap.set("n", "<leader>ot", function()
-- 	require("opencode").toggle()
-- end, { desc = "[O]pencode [T]oggle" })
-- vim.keymap.set("n", "<leader>on", function()
-- 	require("opencode").command("session.new")
-- end, { desc = "[O]pencode [N]ew Session" })
-- vim.keymap.set({ "n", "x" }, "<leader>or", function()
-- 	return require("opencode").operator("@this: ")
-- end, { desc = "[O]pencode Add [R]ange", expr = true })
-- vim.keymap.set({ "n", "x" }, "<leader>oR", function()
-- 	return require("opencode").ask("@this: ")
-- end, { desc = "[O]pencode Add [R]ange", expr = true })
-- vim.keymap.set("n", "<leader>ol", function()
-- 	return require("opencode").operator("@this: ") .. "_"
-- end, { desc = "[O]pencode Add [L]ine", expr = true })
-- vim.keymap.set("n", "<leader>ou", function()
-- 	require("opencode").command("session.half.page.up")
-- end, { desc = "Scroll [O]pencode [U]p" })
-- vim.keymap.set("n", "<leader>od", function()
-- 	require("opencode").command("session.half.page.down")
-- end, { desc = "Scroll [O]pencode [D]own" })
-- vim.keymap.set("n", "<leader>oc", function()
-- 	require("opencode").command("agent.cycle")
-- end, { desc = "[O]pencode Agent [C]ycle" })

-- Toggle Line Wrapping
vim.keymap.set("n", "<leader>cw", function()
	vim.opt.wrap = not vim.opt.wrap
end, { desc = "Toggle Line [W]rapping" })

-- Harpoon, except for <leader>hh
local harpoon = require("harpoon")
vim.keymap.set("n", "<leader>hl", function()
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "[H]arpoon [L]ist" })
vim.keymap.set("n", "<leader>ha", function()
	harpoon:list():add()
end, { desc = "[H]arpoon [A]dd" })
vim.keymap.set("n", "<leader>hn", function()
	harpoon:list():next()
end, { desc = "[H]arpoon [N]ext" })
vim.keymap.set("n", "<leader>hp", function()
	harpoon:list():prev()
end, { desc = "[H]arpoon [P]revious" })
vim.keymap.set("n", "<leader>hr", function()
	harpoon:list():remove()
end, { desc = "[H]arpoon [R]emove" })

-- Specific Numbers
vim.keymap.set("n", "<leader>h1", function()
	harpoon:list():select(1)
end, { desc = "[H]arpoon Select 1" })
vim.keymap.set("n", "<leader>h2", function()
	harpoon:list():select(2)
end, { desc = "[H]arpoon Select 2" })
vim.keymap.set("n", "<leader>h3", function()
	harpoon:list():select(3)
end, { desc = "[H]arpoon Select 3" })
vim.keymap.set("n", "<leader>h4", function()
	harpoon:list():select(4)
end, { desc = "[H]arpoon Select 4" })
vim.keymap.set("n", "<leader>h5", function()
	harpoon:list():select(5)
end, { desc = "[H]arpoon Select 5" })
vim.keymap.set("n", "<leader>h6", function()
	harpoon:list():select(6)
end, { desc = "[H]arpoon Select 6" })
vim.keymap.set("n", "<leader>h7", function()
	harpoon:list():select(7)
end, { desc = "[H]arpoon Select 7" })
vim.keymap.set("n", "<leader>h8", function()
	harpoon:list():select(8)
end, { desc = "[H]arpoon Select 8" })
vim.keymap.set("n", "<leader>h9", function()
	harpoon:list():select(9)
end, { desc = "[H]arpoon Select 9" })
vim.keymap.set("n", "<leader>h0", function()
	harpoon:list():select(10)
end, { desc = "[H]arpoon Select 10" })

-- Diffview
vim.keymap.set("n", "<leader>do", "<cmd>DiffviewOpen<CR>", { desc = "[D]iffview [O]pen" })
vim.keymap.set("n", "<leader>dc", "<cmd>DiffviewClose<CR>", { desc = "[D]iffview [C]lose" })

-- Outline
vim.keymap.set("n", "<leader>co", "<cmd>Outline<CR>", { desc = "Toggle [O]utline" })

-- Treesitter
vim.keymap.set("n", "<leader>cs", function()
	vim.treesitter.start()
end, { desc = "Enable [S]yntax Highlighting" })

-- Noice
vim.keymap.set("n", "<leader>nh", function()
	require("noice").cmd("history")
end, { desc = "[N]oice [H]istory" })
vim.keymap.set("n", "<leader>ne", function()
	require("noice").cmd("errors")
end, { desc = "[N]oice [E]rrors" })
vim.keymap.set("n", "<leader>nl", function()
	require("noice").cmd("last")
end, { desc = "[N]oice [L]ast" })
vim.keymap.set("n", "<leader>nt", function()
	require("noice").cmd("telescope")
end, { desc = "[N]oice [T]elescope" })
vim.keymap.set("n", "<leader>nn", function()
	require("noice").cmd("history")
end, { desc = "[N]oice History" })

-- Colorizer
vim.keymap.set("n", "<leader>cc", "<cmd>ColorizerToggle<CR>", { desc = "Toggle [C]olorizer" })
