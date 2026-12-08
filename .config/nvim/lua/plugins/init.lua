local gh = function(repo) return "https://github.com/" .. repo end

local specs = {
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  { src = gh("nvim-tree/nvim-web-devicons") },
  { src = gh("folke/which-key.nvim") },
  { src = gh("MunifTanjim/nui.nvim") },
  { src = gh("nvim-neotest/nvim-nio") },
  { src = gh("rcarriga/nvim-notify") },
  { src = gh("folke/noice.nvim") },
  { src = gh("goolord/alpha-nvim") },
  { src = gh("romgrk/barbar.nvim") },
  { src = gh("stevearc/oil.nvim") },
  { src = gh("ibhagwan/fzf-lua") },
  { src = gh("akinsho/toggleterm.nvim") },
  { src = gh("saghen/blink.cmp"), version = vim.version.range("^1") },
  { src = gh("rafamadriz/friendly-snippets") },
  { src = gh("kylechui/nvim-surround") },
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
  { src = gh("windwp/nvim-ts-autotag") },
  { src = gh("windwp/nvim-autopairs") },
  { src = gh("OXY2DEV/markview.nvim") },
  { src = gh("lewis6991/gitsigns.nvim") },
  { src = gh("tpope/vim-fugitive") },
  { src = gh("neovim/nvim-lspconfig") },
  { src = gh("b0o/SchemaStore.nvim") },
  { src = gh("mason-org/mason.nvim") },
  { src = gh("mason-org/mason-lspconfig.nvim") },
  { src = gh("WhoIsSethDaniel/mason-tool-installer.nvim") },
  { src = gh("folke/trouble.nvim") },
  { src = gh("stevearc/conform.nvim") },
  { src = gh("mfussenegger/nvim-lint") },
  { src = gh("mfussenegger/nvim-dap") },
  { src = gh("rcarriga/nvim-dap-ui") },
  { src = gh("theHamsta/nvim-dap-virtual-text") },
  { src = gh("mfussenegger/nvim-jdtls") },
  { src = gh("nvim-lua/plenary.nvim") },
  { src = gh("eatgrass/maven.nvim") },
  { src = gh("JavaHello/spring-boot.nvim") },
  { src = gh("junegunn/goyo.vim") },
  { src = gh("junegunn/limelight.vim") },
}

vim.env.MASON = vim.env.MASON or (vim.fn.stdpath("data") .. "/mason")

vim.pack.add(specs, { load = true, confirm = false })

require("plugins.theme")
require("plugins.ui")
require("plugins.navigation")
require("plugins.editing")
require("plugins.git")
require("plugins.lsp")
require("plugins.writing")
