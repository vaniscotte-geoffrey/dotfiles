-- Better Paster (Doesn't replace clipboard with deleted text)
vim.keymap.set("v", "p", '"_dP', opts)

-- Auto-close pairs (simple, no plugin needed)
-- vim.keymap.set("i", "`", "``<left>")
-- vim.keymap.set("i", '"', '""<left>')
-- vim.keymap.set("i", "(", "()<left>")
-- vim.keymap.set("i", "[", "[]<left>")
-- vim.keymap.set("i", "{", "{}<left>")
-- vim.keymap.set("i", "<", "<><left>")


-- Save file (works in all modes)
vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })
