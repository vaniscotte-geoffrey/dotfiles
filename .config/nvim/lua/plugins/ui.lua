local map = vim.keymap.set

require("which-key").setup({
	preset = "modern",
	win = { border = "rounded" },
	icons = { breadcrumb = "»", separator = "➜", group = "+" },
	spec = {
		{ "<leader>f", group = "Find / Format" },
		{ "<leader>b", group = "Buffers" },
		{ "<leader>c", group = "Code" },
		{ "<leader>d", group = "Debug" },
		{ "<leader>g", group = "Git" },
		{ "<leader>j", group = "Java" },
		{ "<leader>t", group = "Terminal" },
		{ "<leader>x", group = "Diagnostics" },
		{ "<leader>z", group = "Writing" },
	},
})

require("notify").setup({
	stages = "fade",
	timeout = 2500,
	top_down = false,
	max_height = function()
		return math.floor(vim.o.lines * 0.5)
	end,
	max_width = function()
		return math.floor(vim.o.columns * 0.4)
	end,
})

require("noice").setup({
	notify = { enabled = true, view = "notify" },
	popupmenu = { enabled = false },
	lsp = {
		progress = { enabled = true },
		message = { enabled = true, view = "notify" },
		hover = { enabled = true },
		signature = { enabled = true },
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = false,
			["vim.lsp.util.stylize_markdown"] = false,
		},
	},
	presets = {
		bottom_search = true,
		command_palette = true,
		long_message_to_split = true,
		lsp_doc_border = true,
	},
	routes = {
		{ filter = { event = "msg_show", kind = "search_count" }, opts = { skip = true } },
	},
})

vim.g.barbar_auto_setup = false
require("barbar").setup({
	icons = {
		button = "×",
		filetype = { enabled = true },
		separator = { left = "", right = "" },
		current = { icon = "●" },
		inactive = { icon = "○" },
	},
	animations = false,
	exclude_ft = { "alpha", "oil", "nofile" },
})

local function separator_highlights()
	local colors = require("catppuccin.palettes").get_palette()
	local tabline = vim.api.nvim_get_hl(0, { name = "TabLineFill" })
	local tabline_bg = tabline.bg or vim.api.nvim_get_hl(0, { name = "TabLine" }).bg or colors.base
	vim.api.nvim_set_hl(0, "BufferCurrentSign", { fg = tabline_bg, bg = colors.base })
	vim.api.nvim_set_hl(0, "BufferCurrentSignRight", { fg = colors.base, bg = tabline_bg })
end

separator_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = separator_highlights })

map("n", "<Tab>", "<cmd>BufferNext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>BufferPrevious<cr>", { desc = "Previous buffer" })
map("n", "<leader>bc", "<cmd>BufferClose<cr>", { desc = "Close buffer" })
map("n", "<leader>bC", "<cmd>BufferClose!<cr>", { desc = "Force close buffer" })
map("n", "<leader>bh", "<cmd>BufferCloseBuffersLeft<cr>", { desc = "Close buffers to the left" })
map("n", "<leader>bl", "<cmd>BufferCloseBuffersRight<cr>", { desc = "Close buffers to the right" })
map("n", "<leader>blc", "<cmd>BufferCloseBuffersRight<cr>", { desc = "Close buffers to the right" })
map("n", "<leader>bhc", "<cmd>BufferCloseBuffersLeft<cr>", { desc = "Close buffers to the left" })
map("n", "<leader>bbc", "<cmd>BufferCloseAllButCurrent<cr>", { desc = "Close all buffers except current" })
map("n", "<leader>bo", "<cmd>BufferCloseAllButCurrent<cr>", { desc = "Close other buffers" })
map("n", "<leader>bp", "<cmd>BufferPin<cr>", { desc = "Pin buffer" })

local dashboard = require("alpha.themes.dashboard")
local palette = require("catppuccin.palettes").get_palette()
vim.api.nvim_set_hl(0, "DashboardHeader", { fg = palette.blue, bold = true })
dashboard.section.header.opts.hl = "DashboardHeader"
dashboard.section.header.val = {
	[[ _   _   _____   ___   __  __   ___   __  __]],
	[[| \ | | | ____| / _ \  \ \ / / |_ _| |  \/  |]],
	[[|  \| | |  _|  | | | |  \ V /   | |  | |\/| |]],
	[[| |\  | | |___ | |_| |   | |    | |  | |  | |]],
	[[|_| \_| |_____| \___/    |_|   |___| |_|  |_|]],
	"",
	[[crafted for focus]],
}
dashboard.section.buttons.val = {
	dashboard.button("e", "  New file", "<cmd>ene<BAR>startinsert<cr>"),
	dashboard.button("f", "  Find file", "<cmd>FzfLua files<cr>"),
	dashboard.button("r", "  Recent files", "<cmd>FzfLua oldfiles<cr>"),
	dashboard.button("g", "  Live grep", "<cmd>FzfLua live_grep<cr>"),
	dashboard.button("s", "  Open config", "<cmd>e $MYVIMRC<cr>"),
	dashboard.button("u", "  Update plugins", "<cmd>PackUpdate<cr>"),
	dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
}
require("alpha").setup(dashboard.config)
