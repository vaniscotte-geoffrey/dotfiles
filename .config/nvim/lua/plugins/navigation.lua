local map = vim.keymap.set

require("oil").setup({
  default_file_explorer = true,
  delete_to_trash = true,
  skip_confirm_for_simple_edits = true,
  columns = { "icon" },
  keymaps = {
    ["<BS>"] = "actions.parent",
    ["q"] = "actions.close",
    ["<Esc>"] = "actions.close",
  },
  view_options = { show_hidden = true, natural_order = true },
  win_options = { winblend = 10 },
})

require("fzf-lua").setup({
  winopts = { height = 0.85, width = 0.9, border = "rounded", preview = { vertical = "down:55%" } },
  fzf_opts = { ["--layout"] = "reverse", ["--info"] = "inline" },
  buffers = { sort_lastused = true },
  grep = { rg_opts = "--hidden --column --line-number --no-heading --color=always --smart-case -g '!.git' -g '!node_modules' -g '!target' -g '!dist'" },
})

require("fzf-lua").register_ui_select()

map("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })
map("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Find buffers" })
map("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>fz", "<cmd>FzfLua git_files<cr>", { desc = "Find git files" })
map("n", "<leader>fs", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", { desc = "Workspace symbols" })
map("n", "<leader>fc", "<cmd>FzfLua commands<cr>", { desc = "Find commands" })
map("n", "<leader>fk", "<cmd>FzfLua keymaps<cr>", { desc = "Find keymaps" })
map("n", "<leader>fd", "<cmd>FzfLua diagnostics_document<cr>", { desc = "Find diagnostics" })
map("n", "<leader>/", function() require("fzf-lua").live_grep({ search_paths = { vim.fn.expand("%") } }) end, { desc = "Grep in current file" })

require("toggleterm").setup({
  size = 20,
  open_mapping = [[<c-\>]],
  direction = "float",
  shade_terminals = true,
  persist_size = true,
  float_opts = { border = "rounded", width = function() return math.floor(vim.o.columns * 0.85) end },
})

map("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })
map("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", { desc = "Float terminal" })
map("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", { desc = "Horizontal terminal" })
map("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", { desc = "Vertical terminal" })
map("t", "<C-x>", "<C-\\><C-n>", { desc = "Leave terminal mode" })
