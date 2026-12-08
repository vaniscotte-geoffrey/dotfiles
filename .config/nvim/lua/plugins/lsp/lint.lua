local map = vim.keymap.set

local lint = require("lint")

lint.linters_by_ft = {
  javascript = { "eslint_d" },
  javascriptreact = { "eslint_d" },
  typescript = { "eslint_d" },
  typescriptreact = { "eslint_d" },
  vue = { "eslint_d" },
  python = { "ruff" },
  sh = { "shellcheck" },
  bash = { "shellcheck" },
}

vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter", "InsertLeave" }, {
  group = vim.api.nvim_create_augroup("UserLint", { clear = true }),
  callback = function() lint.try_lint() end,
  desc = "Run linters",
})

map("n", "<leader>fl", function() lint.try_lint() end, { desc = "Lint buffer" })
