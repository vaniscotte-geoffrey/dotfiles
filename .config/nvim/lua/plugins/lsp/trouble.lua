local map = vim.keymap.set

require("trouble").setup({
  mode = "diagnostics",
  auto_open = false,
  auto_close = true,
  follow = true,
  focus = false,
  fold_open = "▾",
  fold_closed = "▸",
  icons = true,
})

map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Toggle diagnostics" })
map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Toggle buffer diagnostics" })
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<cr>", { desc = "Toggle quickfix list" })
map("n", "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Toggle document symbols" })
