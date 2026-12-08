local map = vim.keymap.set

local capabilities = require("plugins.lsp.blink").capabilities()
capabilities.textDocument.foldingRange = { dynamicRegistration = false, lineFoldingOnly = true }

vim.lsp.config("*", { capabilities = capabilities })

require("mason").setup({
  ui = { border = "rounded", icons = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" } },
})

local servers = {
  "lua_ls",
  "ts_ls",
  "angularls",
  "html",
  "cssls",
  "jsonls",
  "tailwindcss",
  "yamlls",
  "bashls",
  "eslint",
  "vue_ls",
  "svelteserver",
  "dockerls",
  "rust_analyzer",
  "gopls",
  "pyright",
  "sqls",
  "postgres_lsp",
  "taplo",
  "marksman",
}

require("mason-lspconfig").setup({
  ensure_installed = servers,
  automatic_enable = { exclude = { "jdtls" } },
})

require("mason-tool-installer").setup({
  ensure_installed = {
    "jdtls",
    "java-debug-adapter",
    "java-test",
    "vscode-spring-boot-tools",
    "stylua",
    "prettier",
    "biome",
    "google-java-format",
    "gofumpt",
    "shfmt",
    "ruff",
    "eslint_d",
    "shellcheck",
    "clang-format",
  },
})

require("plugins.lsp.configs.lua")

vim.lsp.config("ts_ls", {
  init_options = {
    preferences = {
      importModuleSpecifierPreference = "relative",
      includeCompletionsForModuleExports = true,
    },
  },
  settings = {
    typescript = {
      inlayHints = {
        includeInlayParameterNameHints = "none",
        includeInlayFunctionParameterTypeHints = false,
        includeInlayVariableTypeHints = false,
        includeInlayPropertyDeclarationTypeHints = false,
      },
    },
    javascript = {
      inlayHints = {
        includeInlayParameterNameHints = "none",
        includeInlayFunctionParameterTypeHints = false,
        includeInlayVariableTypeHints = false,
      },
    },
  },
})

vim.lsp.config("jsonls", {
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = { command = "clippy" },
      cargo = { buildScripts = { enable = true } },
    },
  },
})

vim.lsp.config("eslint", {
  settings = { eslint = { workingDirectory = { mode = "auto" } } },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
  callback = function(ev)
    local buf = ev.buf
    local opts = { buffer = buf, silent = true }

    map("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to declaration" }))
    map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
    map("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Find references" }))
    map("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to implementation" }))
    map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
    map("n", "<C-k>", vim.lsp.buf.signature_help, vim.tbl_extend("force", opts, { desc = "Signature help" }))
    map("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
    map("x", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
    map("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
    map("n", "<leader>D", vim.lsp.buf.type_definition, vim.tbl_extend("force", opts, { desc = "Type definition" }))
    map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, vim.tbl_extend("force", opts, { desc = "Add workspace folder" }))
    map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, vim.tbl_extend("force", opts, { desc = "Remove workspace folder" }))
    map("n", "<leader>q", vim.diagnostic.setloclist, vim.tbl_extend("force", opts, { desc = "Diagnostics to location list" }))
  end,
  desc = "Configure LSP buffers",
})

require("plugins.lsp.treesitter")
require("plugins.lsp.format")
require("plugins.lsp.lint")
require("plugins.lsp.trouble")
require("plugins.lsp.java")
require("plugins.lsp.spring").setup()
require("plugins.lsp.dap")
