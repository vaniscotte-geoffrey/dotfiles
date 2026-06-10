vim.pack.add({
  { src = "https://github.com/rcarriga/nvim-notify", version = vim.version.range("^3") },
})

require("notify").setup({
  background_colour = "NotifyBackground",
  fps = 30,
  icons = {
    DEBUG = " ",
    ERROR = " ",
    INFO = " ",
    TRACE = "✎ ",
    WARN = " "
  },
  level = 2,
  minimum_width = 50,
  render = "compact",
  stages = "fade",
  time_formats = {
    notification = "%T",
    notification_history = "%FT%T"
  },
  timeout = 5000,
  top_down = false
})

-- vim.notify = require("nvim-notify")
