local M = {}

local function extension_jars()
  local mason = vim.env.MASON or (vim.fn.stdpath("data") .. "/mason")
  local jar_dir = mason .. "/packages/vscode-spring-boot-tools/extension/jars"
  local names = {
    "io.projectreactor.reactor-core.jar",
    "org.reactivestreams.reactive-streams.jar",
    "jdt-ls-commons.jar",
    "jdt-ls-extension.jar",
    "sts-gradle-tooling.jar",
  }
  local jars = {}
  for _, name in ipairs(names) do
    local path = jar_dir .. "/" .. name
    if vim.fn.filereadable(path) == 1 then
      table.insert(jars, path)
    end
  end
  return jars
end

function M.setup()
  local ok, spring = pcall(require, "spring_boot")
  if not ok then
    return
  end

  spring.setup({
    jars = extension_jars(),
    project_filter = function(root)
      return require("spring_boot.util").has_spring_boot_dependency(root)
    end,
    log_file = function()
      return vim.fn.stdpath("log") .. "/spring-boot-ls.log"
    end,
    log_level = "debug",
  })
end

return M
