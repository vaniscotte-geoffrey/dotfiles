-- vim.pack.add({
--   { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
-- })
--
-- require("nvim-treesitter").setup()


vim.pack.add {
  { src = "https://github.com/romus204/tree-sitter-manager.nvim", version = vim.version.range("4.x") }
}

require("tree-sitter-manager").setup({
  -- Default Options
  ensure_installed = {
    "typescript",
    "angular",
    "java",
    "html",
    "css",
    "sql",
  }, -- list of parsers to install at the start of a neovim session. If set to "all", install all parsers.
  -- border = nil, -- border style for the window (e.g. "rounded", "single"), if nil, use the default border style defined by 'vim.o.winborder'. See :h 'winborder' for more info.
  -- auto_install = false, -- if enabled, install missing parsers when editing a new file
  -- highlight = true, -- treesitter highlighting is enabled by default
  -- languages = {}, -- override or add new parser sources
})
