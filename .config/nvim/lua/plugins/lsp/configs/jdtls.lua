local lombok_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls/lombok.jar"

vim.lsp.config("jdtls", {
  cmd = {
    "jdtls",
    "--jvm-arg=-javaagent:" .. lombok_path,
    -- vim.env.JDTLS_ARG,
  }
})
