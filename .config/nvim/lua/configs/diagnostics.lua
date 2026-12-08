local severity = vim.diagnostic.severity

vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  virtual_text = {
    spacing = 4,
    prefix = "●",
    source = "if_many",
    severity = { min = severity.WARN },
  },
  signs = {
    text = {
      [severity.ERROR] = "✖",
      [severity.WARN] = "⚠",
      [severity.INFO] = "ℹ",
      [severity.HINT] = "▸",
    },
    numhl = {
      [severity.ERROR] = "DiagnosticSignError",
      [severity.WARN] = "DiagnosticSignWarn",
      [severity.INFO] = "DiagnosticSignInfo",
      [severity.HINT] = "DiagnosticSignHint",
    },
    linehl = false,
  },
  float = {
    border = "rounded",
    source = "if_many",
    max_width = 90,
  },
})
