local parsers = {
  "lua", "vim", "vimdoc", "regex", "bash", "markdown", "markdown_inline",
  "json", "javascript", "typescript", "tsx", "html", "css", "scss",
  "java", "rust", "python", "go", "yaml", "toml", "sql", "dockerfile",
  "graphql", "vue", "svelte", "gitignore", "diff",
}

require("nvim-treesitter").setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

require("nvim-treesitter").install(parsers)
