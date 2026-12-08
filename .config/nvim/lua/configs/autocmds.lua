local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

vim.api.nvim_create_user_command("PackUpdate", function()
  vim.pack.update()
end, { desc = "Update all plugins" })

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "TermClose", "TermLeave" }, {
  group = augroup,
  callback = function()
    if vim.o.buftype ~= "prompt" then
      vim.cmd.checktime()
    end
  end,
  desc = "Reload files changed on disk",
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function() vim.highlight.on_yank({ timeout = 200 }) end,
  desc = "Highlight yanked text",
})

vim.api.nvim_create_autocmd("VimResized", {
  group = augroup,
  callback = function() vim.cmd.wincmd("=") end,
  desc = "Equalize splits on resize",
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function()
    local line = vim.fn.line("'\"")
    if line > 1 and line <= vim.fn.line("$") then
      vim.cmd.normal({ args = { 'g`"' }, bang = true })
    end
  end,
  desc = "Restore last cursor position",
})

vim.api.nvim_create_autocmd("TermOpen", {
  group = augroup,
  callback = function()
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.cmd.startinsert()
  end,
  desc = "Start terminals in insert mode",
})

local transient = {
  "alpha", "checkhealth", "git", "gitcommit", "help", "lazygit", "man",
  "notify", "noice", "oil", "qf", "trouble", "fugitive", "dapui_*",
  "dap-repl", "markview", "spectre", "terminal",
}

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = transient,
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true, desc = "Close window" })
  end,
  desc = "Make transient buffers easy to close",
})

local prose = { "text", "plaintext", "markdown", "typst", "gitcommit", "rst" }

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = prose,
  callback = function()
    vim.wo.wrap = true
    vim.wo.linebreak = true
    vim.wo.spell = true
  end,
  desc = "Comfortable settings for prose",
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "json", "jsonc", "json5" },
  callback = function() vim.wo.conceallevel = 0 end,
  desc = "Do not conceal JSON",
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  callback = function(ev)
    local ok = pcall(vim.treesitter.start, ev.buf)
    if ok then
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldmethod = "expr"
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
  desc = "Enable treesitter highlighting, folds and indent",
})
