vim.pack.add({
  { src = "https://github.com/bankaert-benoit/nvim-ai-cli", version = "main" }
})

require("nvim-ai-cli").setup({
  cmd = "gemini",
})
