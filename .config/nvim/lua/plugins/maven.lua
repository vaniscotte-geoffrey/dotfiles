vim.pack.add({
  {
    src = "https://github.com/eatgrass/maven.nvim",
    version = "main",
    cmd = { "Maven", "MavenExec" },
  },
  { src = "https://github.com/nvim-lua/plenary.nvim" }
})

require('maven').setup({
  executable="./mvnw"
})
