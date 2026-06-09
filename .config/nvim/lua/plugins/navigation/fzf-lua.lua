vim.pack.add({
  { src = "https://github.com/ibhagwan/fzf-lua", version = "main" }
})

require("fzf-lua").setup()

vim.keymap.set("n", "<leader>ff", "<CMD>FzfLua files<CR>", { desc = "Open files fuzzy search" })
vim.keymap.set("n", "<leader>fg", "<CMD>FzfLua live_grep<CR>", { desc = "Open grep fuzzy search" })
