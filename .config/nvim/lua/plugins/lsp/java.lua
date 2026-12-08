local map = vim.keymap.set
local mason = vim.fn.stdpath("data") .. "/mason"

local M = {}

require("maven").setup({ executable = "mvn" })
map("n", "<leader>mv", "<cmd>Maven<cr>", { desc = "Toggle Maven panel" })
map("n", "<leader>mo", "<cmd>MavenExec<cr>", { desc = "Run Maven goal" })

local function expand(pattern)
  return vim.fn.glob(mason .. pattern, true, true)
end

function M.bundles()
  local bundles = expand("/packages/java-debug-adapter/extension/server/*.jar")

  local excluded = {
    ["com.microsoft.java.test.runner-jar-with-dependencies.jar"] = true,
    ["jacocoagent.jar"] = true,
  }
  for _, jar in ipairs(expand("/packages/java-test/extension/server/*.jar")) do
    if not excluded[vim.fn.fnamemodify(jar, ":t")] then
      table.insert(bundles, jar)
    end
  end

  local ok, spring = pcall(require, "spring_boot")
  if ok then
    vim.list_extend(bundles, spring.java_extensions())
  end

  return bundles
end

function M.config()
  local root = vim.fs.root(0, {
    "gradlew", "mvnw", "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", ".git",
  }) or vim.fn.getcwd()

  local project = vim.fn.fnamemodify(root, ":t")
  local workspace = vim.fn.stdpath("cache") .. "/jdtls/" .. project
  local java_home = vim.env.JAVA_HOME

  local cmd = { "jdtls", "-data", workspace }
  local lombok = expand("/packages/jdtls/lombok.jar")
  if #lombok > 0 and lombok[1] ~= "" then
    table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok[1])
  end

  return {
    name = "jdtls",
    cmd = cmd,
    root_dir = root,
    init_options = { bundles = M.bundles() },
    settings = {
      java = {
        home = java_home,
        configuration = {
          runtimes = java_home and { { name = "JavaSE-21", path = java_home } } or {},
        },
        inlayHints = { parameterNames = { enabled = "none" } },
        saveActions = { organizeImports = true },
        sources = { organizeImports = { starThreshold = 9, staticStarThreshold = 3 } },
        codeGeneration = {
          toString = {
            template = "${object.className}{${member.name()}=${member.value()}, ${otherMembers}}",
          },
        },
        completion = {
          favoriteStaticMembers = {
            "org.junit.Assert.*",
            "org.junit.jupiter.api.Assertions.*",
            "java.util.Objects.requireNonNull",
            "java.util.Objects.equals",
            "org.mockito.Mockito.*",
          },
        },
      },
    },
  }
end

function M.keymaps()
  local buf = vim.api.nvim_get_current_buf()
  local opts = { buffer = buf, silent = true }
  local jdtls = require("jdtls")

  map("n", "<leader>jo", jdtls.organize_imports, vim.tbl_extend("force", opts, { desc = "Organize imports" }))
  map("n", "<leader>jv", jdtls.extract_variable, vim.tbl_extend("force", opts, { desc = "Extract variable" }))
  map("v", "<leader>jv", function() jdtls.extract_variable(true) end, vim.tbl_extend("force", opts, { desc = "Extract variable" }))
  map("n", "<leader>jc", function() jdtls.extract_constant() end, vim.tbl_extend("force", opts, { desc = "Extract constant" }))
  map("v", "<leader>jc", function() jdtls.extract_constant(true) end, vim.tbl_extend("force", opts, { desc = "Extract constant" }))
  map("v", "<leader>jm", function() jdtls.extract_method(true) end, vim.tbl_extend("force", opts, { desc = "Extract method" }))
  map("n", "<leader>jb", function() jdtls.javap() end, vim.tbl_extend("force", opts, { desc = "Show bytecode" }))
  map("n", "<leader>jC", function() jdtls.compile("full") end, vim.tbl_extend("force", opts, { desc = "Compile project" }))
  map("n", "<leader>jr", "<cmd>JdtRestart<cr>", vim.tbl_extend("force", opts, { desc = "Restart jdtls" }))
  map("n", "<leader>ju", "<cmd>JdtUpdateConfig<cr>", vim.tbl_extend("force", opts, { desc = "Update Java config" }))
  map("n", "<leader>jt", jdtls.test_class, vim.tbl_extend("force", opts, { desc = "Test class" }))
  map("n", "<leader>jn", jdtls.test_nearest_method, vim.tbl_extend("force", opts, { desc = "Test nearest method" }))
  map("n", "<leader>js", "<cmd>SpringBoot<cr>", vim.tbl_extend("force", opts, { desc = "Spring symbols" }))
end

function M.attach()
  require("jdtls").start_or_attach(M.config())
  M.keymaps()
end

return M
