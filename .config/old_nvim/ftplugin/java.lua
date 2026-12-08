local jdtls = require('jdtls')

local mason_path = vim.fn.stdpath("data") .. "/mason/packages"
local lombok_path = mason_path .. "/jdtls/lombok.jar"

local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/" .. project_name

local config = {
  name = "jdtls",

  cmd = {
    "jdtls",
    "--jvm-arg=-javaagent:" .. lombok_path,
    "-data", workspace_dir,
  },

  root_dir = vim.fs.root(0, {
    'gradlew', '.git', 'mvnw',
    'build.gradle', 'build.gradle.kts',
    'pom.xml',
    'build.xml',
  }),

  init_options = {
    bundles = {},
  },

  settings = {
    java = {
      inlayHints = {
        parameterNames = { enabled = "all" },
      },
      configuration = {
        runtimes = {
          {
            name = "JavaSE-21",
            path = vim.env.JAVA_HOME,
          },
        },
      },
    },
  },
}

jdtls.start_or_attach(config)
