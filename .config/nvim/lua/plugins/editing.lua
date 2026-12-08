local map = vim.keymap.set

require("blink.cmp").setup({
  keymap = { preset = "enter" },
  appearance = { nerd_font_variant = "mono" },
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 200 },
    trigger = { show_on_trigger_character = true },
    list = { selection = { preselect = true, auto_insert = true } },
  },
  signature = { enabled = true },
  cmdline = { enabled = true },
  snippets = { preset = "default" },
  sources = { default = { "lsp", "path", "snippets", "buffer" } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

require("nvim-surround").setup()
require("nvim-ts-autotag").setup()
require("nvim-autopairs").setup({
  check_ts = true,
  ts_config = {
    lua = { "string", "source" },
    javascript = { "string", "template_string" },
    java = false,
  },
})
require("markview").setup({
  preview = false,
  modes = { n = { enable = true } },
})

map("n", "<leader>cm", "<cmd>Markview toggle<cr>", { desc = "Toggle markdown rendering" })
