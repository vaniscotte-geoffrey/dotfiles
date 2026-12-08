vim.pack.add({
  { src = "https://github.com/junegunn/goyo.vim", version = "master" },
  { src = "https://github.com/junegunn/limelight.vim", version = "master" }
})

vim.api.nvim_create_user_command('WritingMode', function()
  vim.cmd(":Goyo")
  vim.cmd(":Limelight!! 0.5")
end, {})


vim.api.nvim_create_user_command('WritingModeOff', function()
  vim.cmd(":Goyo!")
  vim.cmd(":Limelight!")
end, {})

vim.keymap.set("n", "<C-w>", "<cmd>WritingMode<cr>")
