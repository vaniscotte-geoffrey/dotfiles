require("plugins.ui")
require("plugins.themes")
require("plugins.commands")
require("plugins.navigation")
require("plugins.lsp")
require("plugins.editing")
require("plugins.writing")
require("plugins.git")
require("plugins.ai")

vim.pack.add({
  { src = "https://github.com/vaniscotte-geoffrey/scribe.nvim", version = "master" }
})

require("scribe").setup()
