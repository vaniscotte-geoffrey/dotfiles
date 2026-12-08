local opt = vim.opt

opt.number = true
opt.relativenumber = false
opt.cursorline = true
opt.cursorcolumn = false
opt.wrap = false
opt.scrolloff = 10
opt.sidescrolloff = 8

opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true
opt.shiftround = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true

opt.termguicolors = true
opt.signcolumn = "yes"
opt.showmatch = true
opt.matchtime = 2
opt.cmdheight = 1
opt.showmode = false
opt.pumheight = 12
opt.pumblend = 10
opt.winblend = 0
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2
opt.concealcursor = ""
opt.synmaxcol = 300
opt.ruler = false
opt.virtualedit = "block"
opt.winminwidth = 5
opt.fillchars = { eob = " " }
opt.shortmess:append("c")

opt.hidden = true
opt.errorbells = false
opt.backspace = "indent,eol,start"
opt.autochdir = false
opt.selection = "inclusive"
opt.mouse = "a"
opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus"
opt.encoding = "UTF-8"
opt.confirm = true

opt.undofile = true
opt.undodir = vim.fn.stdpath("state") .. "/undo"
opt.backup = false
opt.writebackup = false
opt.swapfile = false

opt.smoothscroll = true
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = "v:lua.vim.treesitter.foldtext()"
opt.foldlevel = 99
opt.formatoptions = "jcroqlnt"
opt.grepformat = "%f:%l:%c:%m"
opt.grepprg = "rg --vimgrep"

opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"

opt.wildmenu = true
opt.wildmode = "longest:full,full"
opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.jar", "node_modules", "target", "dist" })
opt.diffopt:append("linematch:60")
opt.jumpoptions = "view"
opt.laststatus = 3
opt.linebreak = true
opt.display = "lastline"

vim.g.markdown_recommended_style = 0
vim.g.netrw_banner = 0

vim.filetype.add({
  extension = { env = "dotenv" },
  filename = {
    [".env"] = "dotenv",
    env = "dotenv",
  },
  pattern = {
    ["[jt]sconfig.*.json"] = "jsonc",
    ["%.env%.[%w_.-]+"] = "dotenv",
  },
})
