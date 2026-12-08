local map = vim.keymap.set

vim.api.nvim_create_user_command("WritingMode", function()
  vim.cmd.Goyo()
  vim.cmd.Limelight()
  vim.wo.wrap = true
  vim.wo.linebreak = true
  vim.wo.spell = true
  vim.wo.relativenumber = false
end, { desc = "Enter distraction-free writing mode" })

vim.api.nvim_create_user_command("WritingModeOff", function()
  vim.cmd.GoyoOff()
  vim.cmd.LimelightOff()
  vim.wo.wrap = false
  vim.wo.spell = false
end, { desc = "Leave distraction-free writing mode" })

map("n", "<leader>zw", "<cmd>WritingMode<cr>", { desc = "Enter writing mode" })
map("n", "<leader>zW", "<cmd>WritingModeOff<cr>", { desc = "Leave writing mode" })
