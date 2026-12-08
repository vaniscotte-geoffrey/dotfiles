require("catppuccin").setup({
  flavour = "auto",
  background = { light = "latte", dark = "mocha" },
  transparent_background = false,
  term_colors = false,
  dim_inactive = { enabled = true, shade = "dark", percentage = 0.12 },
  styles = {
    comments = { "italic" },
    conditionals = { "italic" },
    keywords = { "italic" },
    strings = {},
    functions = {},
    types = {},
  },
  integrations = {
    cmp = true,
    gitsigns = true,
    which_key = true,
    treesitter = true,
    dap = true,
    dapui = true,
    noice = true,
    native_lsp = {
      enabled = true,
      virtual_text = {
        errors = { "italic" },
        hints = { "italic" },
        warnings = { "italic" },
        information = { "italic" },
      },
    },
  },
})

vim.cmd.colorscheme("catppuccin")
