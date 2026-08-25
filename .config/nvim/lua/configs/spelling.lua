vim.o.spell = true
vim.o.spelllang = "fr"

vim.keymap.set("n", "<leader>sp", "<cmd>set spell!<cr>")

vim.api.nvim_set_hl(0, "SpellBad", { cterm = underline, ctermfg = "NONE", ctermbg = "NONE" })
vim.api.nvim_set_hl(0, "SpellCap", { cterm = underline, ctermfg = "NONE", ctermbg = "NONE" })
vim.api.nvim_set_hl(0, "SpellLocal", { cterm = underline, ctermfg = "NONE", ctermbg = "NONE" })
vim.api.nvim_set_hl(0, "SpellRare", { cterm = underline, ctermfg = "NONE", ctermbg = "NONE" })
