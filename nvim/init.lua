-- Set leader key to space
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.termguicolors = true

-- Load keymaps
require("config.lazy")
require("config.options")
require("config.theme")
require("config.mappings")

-- This is here because config.theme is overwritten by
-- the theme picker
local lualine_theme
local t = vim.g.colors_name

if t == "gruvbox" then
  lualine_theme = "gruvbox"
elseif string.find(t, "catppuccin") then
  lualine_theme = "palenight"
elseif string.find(t, "tokyonight") then
  lualine_theme = "ayu_mirage"
else
  lualine_theme = "tomorrow_night"
end

require("lualine").setup({
  options = {
    theme = lualine_theme,
  },
})

-- Language Specific Setups
-- Note: Still use Mason to install LSPs, this just ensures that
-- TreeSitter is setup properly, and that lua understands vim
-- config files.
local treesitter_languages = {
  "jsx",
  "javascript",
  "astro",
  "lua",
  "tsx",
  "typescript",
  "markdown",
  "markdown_inline",
  "html",
  "latex",
  "typst",
  "yaml",
  "vimdoc",
  "vim",
  "kotlin",
  "java",
  "c",
  "diff",
  "go",
  "regex",
  "bash"
}

local mason_languages = {
  "lua_ls",
  "gopls",
  "kotlin_lsp",
  "rust_analyzer",
}

vim.filetype.add({
  extension = {
    ["http"] = "http",
  },
})

require("nvim-treesitter").install(treesitter_languages)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "rust", "javascript", "kotlin", "java", "lua", "go", "http", "jsx", "typescript", "tsx", "gd", "godot", "yaml", "AgenticChat" },
  callback = function()
    vim.treesitter.start()
  end,
})

require("mason-lspconfig").setup({
  ensure_installed = mason_languages,
})

vim.lsp.config("lua_ls", {
  settings = { Lua = { diagnostics = { globals = { "vim", "require" } } } },
})

-- This seems to want to go last, otherwise it complains
require("bufferline").setup()

-- vim: ts=2 sts=2 sw=2 et
