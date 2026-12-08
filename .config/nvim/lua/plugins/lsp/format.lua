local map = vim.keymap.set

local function remove_unused_imports(bufnr)
  local client = vim.lsp.get_clients({ bufnr = bufnr, name = "ts_ls" })[1]
  if not client or not client:supports_method("textDocument/codeAction", bufnr) then
    return
  end

  local params = {
    textDocument = vim.lsp.util.make_text_document_params(bufnr),
    range = {
      start = { line = 0, character = 0 },
      ["end"] = { line = vim.api.nvim_buf_line_count(bufnr) - 1, character = 0 },
    },
    context = { diagnostics = {}, only = { "source.removeUnusedImports" } },
  }

  local done, actions, err = false, nil, nil
  client:request("textDocument/codeAction", params, function(error, result)
    err, actions, done = error, result, true
  end)
  vim.wait(3000, function() return done end)

  if err or not actions then
    return
  end

  for _, action in ipairs(actions) do
    if action.edit then
      vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
    end
  end
end

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("UserRemoveUnusedImports", { clear = true }),
  callback = function(ev)
    if vim.tbl_contains({ "javascript", "javascriptreact", "typescript", "typescriptreact" }, vim.bo[ev.buf].filetype) then
      remove_unused_imports(ev.buf)
    end
  end,
  desc = "Remove unused imports on save",
})

require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "biome", "prettier" },
    javascriptreact = { "biome", "prettier" },
    typescript = { "biome", "prettier_single_quote" },
    typescriptreact = { "biome", "prettier_single_quote" },
    vue = { "prettier" },
    svelte = { "prettier" },
    html = { "prettier" },
    css = { "biome", "prettier" },
    scss = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    rust = { "rustfmt" },
    java = { "google-java-format" },
    go = { "gofumpt" },
    python = { "ruff" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    c = { "clang_format" },
    cpp = { "clang_format" },
    ["_"] = { "trim_whitespace" },
  },
  format_on_save = { timeout_ms = 2000, lsp_fallback = true },
  formatters = {
    prettier = {
      prepend_args = {
        "--bracket-same-line",
        "--html-whitespace-sensitivity",
        "ignore",
      },
    },
    prettier_single_quote = {
      inherit = "prettier",
      prepend_args = {
        "--single-quote",
        "--bracket-same-line",
        "--html-whitespace-sensitivity",
        "ignore",
      },
    },
    shfmt = { prepend_args = { "-i", "2" } },
  },
})

map("n", "<leader>fm", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format buffer" })
