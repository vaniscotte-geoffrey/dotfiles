local M = {}

local function mode()
  local current = vim.api.nvim_get_mode().mode
  local modes = {
    n = "NORMAL", no = "NORMAL", nov = "NORMAL", noV = "NORMAL", ["no\22"] = "NORMAL",
    niI = "INSERT", niR = "INSERT", niV = "INSERT",
    i = "INSERT", ic = "INSERT", ix = "INSERT", ia = "INSERT",
    v = "VISUAL", vs = "VISUAL", V = "V-LINE", Vs = "V-LINE",
    ["\22"] = "V-BLOCK", ["\22s"] = "V-BLOCK",
    c = "COMMAND", ct = "COMMAND", cv = "COMMAND",
    t = "TERMINAL", nt = "TERMINAL", R = "REPLACE",
  }
  return modes[current] or current:upper()
end

local function git()
  local head = vim.b.gitsigns_head
  if not head then
    return ""
  end
  local status = vim.b.gitsigns_status_dict or {}
  local added = status.added and status.added > 0 and (" +" .. status.added) or ""
  local changed = status.changed and status.changed > 0 and (" ~" .. status.changed) or ""
  local removed = status.removed and status.removed > 0 and (" -" .. status.removed) or ""
  return "%#StatuslineGit# " .. head .. added .. changed .. removed .. "%* "
end

local function filetype()
  local ft = vim.bo.filetype
  if ft == "" then
    return ""
  end
  local icon = ""
  local ok, devicons = pcall(require, "nvim-web-devicons")
  if ok then
    local name = vim.fn.expand("%:t")
    icon = devicons.get_icon(name, vim.fn.expand("%:e"), { default = true }) or ""
  end
  return "%#StatuslineFiletype#" .. icon .. " " .. ft:upper() .. "%* "
end

local function diagnostics()
  local counts = { E = 0, W = 0, I = 0 }
  for _, diagnostic in ipairs(vim.diagnostic.get(0)) do
    if diagnostic.severity == vim.diagnostic.severity.ERROR then
      counts.E = counts.E + 1
    elseif diagnostic.severity == vim.diagnostic.severity.WARN then
      counts.W = counts.W + 1
    else
      counts.I = counts.I + 1
    end
  end
  local parts = {}
  if counts.E > 0 then table.insert(parts, "%#StatuslineError#✖ " .. counts.E .. "%*") end
  if counts.W > 0 then table.insert(parts, "%#StatuslineWarn#⚠ " .. counts.W .. "%*") end
  if counts.I > 0 then table.insert(parts, "%#StatuslineInfo#ℹ " .. counts.I .. "%*") end
  return table.concat(parts, " ")
end

function M.active()
  local pieces = {
    "%#StatuslineMode# " .. mode() .. " %*",
    git(),
    "%#StatuslinePath# %f%*",
    "%#StatuslineModified#%m%*%#StatuslineReadonly#%r%*",
    "%=",
    diagnostics(),
    " ",
    filetype(),
    "%#StatuslinePos# %l:%c %P %*",
  }
  return table.concat(pieces)
end

vim.api.nvim_set_hl(0, "StatuslineMode", { link = "CursorLineNr" })
vim.api.nvim_set_hl(0, "StatuslineGit", { link = "GitBranch" })
vim.api.nvim_set_hl(0, "StatuslinePath", { link = "Normal" })
vim.api.nvim_set_hl(0, "StatuslineModified", { fg = "#f9e2af" })
vim.api.nvim_set_hl(0, "StatuslineReadonly", { fg = "#f38ba8" })
vim.api.nvim_set_hl(0, "StatuslineFiletype", { link = "Comment" })
vim.api.nvim_set_hl(0, "StatuslineError", { link = "DiagnosticError" })
vim.api.nvim_set_hl(0, "StatuslineWarn", { link = "DiagnosticWarn" })
vim.api.nvim_set_hl(0, "StatuslineInfo", { link = "DiagnosticInfo" })
vim.api.nvim_set_hl(0, "StatuslinePos", { link = "LineNr" })

vim.o.statusline = "%!v:lua.require('configs.statusline').active()"

return M
