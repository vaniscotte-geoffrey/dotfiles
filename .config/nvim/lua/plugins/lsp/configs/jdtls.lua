vim.lsp.config("jdtls", {
  cmd = {
    "jdtls",
    vim.env.JDTLS_ARG,
  }
})
