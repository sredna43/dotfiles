-- Set a bunch of global VIM options

vim.opt.relativenumber = true
vim.opt.number = true

vim.opt.timeoutlen = 750
vim.opt.ttimeoutlen = 0

vim.opt.mouse = "a"

vim.opt.showmode = false

-- vim.o.clipboard = "unnamedplus"

vim.opt.breakindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.signcolumn = "yes"

vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.opt.inccommand = "split"

vim.opt.cursorline = true

vim.opt.scrolloff = 15

vim.opt.confirm = true

vim.opt.undofile = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

vim.o.guifont = "Hurmit Nerd Font Mono"

-- Treat mdx as markdown, used for Astro
vim.filetype.add({
	extension = {
		mdx = "markdown",
	},
})

-- Copilot
vim.g.copilot_no_tab_map = true
vim.g.copilot_enabled = false

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.diagnostic.config({
	severity_sort = true,
	float = { border = "rounded", source = "if_many" },
	underline = { severity = vim.diagnostic.severity.ERROR },
	signs = vim.g.have_nerd_font and {
		text = {
			[vim.diagnostic.severity.ERROR] = "󰅚 ",
			[vim.diagnostic.severity.WARN] = "󰀪 ",
			[vim.diagnostic.severity.INFO] = "󰋽 ",
			[vim.diagnostic.severity.HINT] = "󰌶 ",
		},
	} or {},
	virtual_text = {
		source = "if_many",
		spacing = 2,
		format = function(diagnostic)
			local diagnostic_message = {
				[vim.diagnostic.severity.ERROR] = diagnostic.message,
				[vim.diagnostic.severity.WARN] = diagnostic.message,
				[vim.diagnostic.severity.INFO] = diagnostic.message,
				[vim.diagnostic.severity.HINT] = diagnostic.message,
			}
			return diagnostic_message[diagnostic.severity]
		end,
	},
})

if vim.g.neovide then
	vim.o.guifont = "Hurmit Nerd Font Mono:h12"
	vim.g.neovide_scale_factor = 1.0
	vim.opt.linespace = 0
end
