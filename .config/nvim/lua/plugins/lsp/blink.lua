local M = {}

function M.capabilities(overrides)
  return require("blink.cmp").get_lsp_capabilities(overrides or {})
end

return M
