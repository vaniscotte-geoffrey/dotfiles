vim.pack.add({
  { src = "https://github.com/mfussenegger/nvim-jdtls", version = "master" }
});

vim.lsp.config("jdtls", {
  cmd = {
    "jdtls",
    "--jvm-arg=-javaagent:" .. "/home/geoffrey/lombok.jar",
  },
})

vim.lsp.enable("jdtls")
