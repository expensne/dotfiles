local jdtls = require "jdtls"

local home = os.getenv "HOME"

-- Mason path (NvChad uses Mason by default)
local mason = vim.fn.stdpath "data" .. "/mason"
local jdtls_path = mason .. "/packages/jdtls"

-- Lombok jar: point this to your actual jar
local lombok_jar = home .. "/.local/share/lombok/lombok.jar"

-- Pick a project root (Maven)
local root_markers = { "mvnw", "pom.xml", ".git" }
local root_dir = require("jdtls.setup").find_root(root_markers)
if root_dir == nil then
  return
end

local java_home = os.getenv "JAVA_HOME"
if not java_home or java_home == "" then
  vim.notify("JAVA_HOME environment variable is not set. Please set it to your JDK path.", vim.log.levels.ERROR)
  return
end
local java = java_home .. "/bin/java"
if vim.fn.executable(java) ~= 1 then
  vim.notify("Java executable not found or not executable: " .. java, vim.log.levels.ERROR)
  return
end

local lombok_file = io.open(lombok_jar, "rb")
if not lombok_file then
  vim.notify("Lombok jar not found or not readable: " .. lombok_jar, vim.log.levels.ERROR)
  return
end
local lombok_header = lombok_file:read(4)
lombok_file:close()
if lombok_header ~= "PK\003\004" then
  vim.notify("Lombok jar has an invalid JAR header: " .. lombok_jar, vim.log.levels.ERROR)
  return
end

-- workspace per project
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = home
  .. "/.local/share/nvim/jdtls-workspaces/"
  .. project_name
  .. "-"
  .. vim.fn.sha256(vim.fn.fnamemodify(root_dir, ":p"))

-- macOS launcher (jdtls ships different configs per OS)
local config_dir = jdtls_path .. "/config_mac"
if vim.fn.isdirectory(config_dir) ~= 1 then
  vim.notify("jdtls configuration directory not found: " .. config_dir, vim.log.levels.ERROR)
  return
end

-- Find the Equinox launcher jar
local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar", true, true)[1]
if not launcher_jar or vim.fn.filereadable(launcher_jar) ~= 1 then
  vim.notify("jdtls launcher jar not found or not readable. Is jdtls installed in Mason?", vim.log.levels.ERROR)
  return
end

local cmd = {
  java,
  "-Declipse.application=org.eclipse.jdt.ls.core.id1",
  "-Dosgi.bundles.defaultStartLevel=4",
  "-Declipse.product=org.eclipse.jdt.ls.core.product",
  "-Dlog.protocol=true",
  "-Dlog.level=ALL",
  "-Xms1g",

  -- Lombok support:
  "-javaagent:" .. lombok_jar,

  "--add-modules=ALL-SYSTEM",
  "--add-opens",
  "java.base/java.util=ALL-UNNAMED",
  "--add-opens",
  "java.base/java.lang=ALL-UNNAMED",

  "-jar",
  launcher_jar,
  "-configuration",
  config_dir,
  "-data",
  workspace_dir,
}

local settings = {
  java = {
    -- helps jdtls pick correct runtime
    configuration = {
      runtimes = {
        {
          name = "JavaSE-21",
          path = java_home,
        },
      },
    },
    maven = { downloadSources = true },
    eclipse = { downloadSources = true },
    referencesCodeLens = { enabled = true },
    signatureHelp = { enabled = true },
    completion = {
      favoriteStaticMembers = {
        "org.junit.jupiter.api.Assertions.*",
        "org.mockito.Mockito.*",
      },
    },
  },
}

local bundles = {}

local debug_adapters =
  vim.fn.glob(mason .. "/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar", true, true)
vim.list_extend(bundles, debug_adapters)

local test_bundles = vim.fn.glob(mason .. "/packages/java-test/extension/server/*.jar", true, true)
for _, bundle in ipairs(test_bundles) do
  local name = vim.fn.fnamemodify(bundle, ":t")
  if name ~= "jacocoagent.jar" and name ~= "com.microsoft.java.test.runner-jar-with-dependencies.jar" then
    table.insert(bundles, bundle)
  end
end

local config = {
  cmd = cmd,
  root_dir = root_dir,
  settings = settings,
  init_options = {
    bundles = bundles,
  },
  on_attach = function(client, bufnr)
    -- Disable semantic tokens so Tree-sitter colors win
    -- client.server_capabilities.semanticTokensProvider = nil
    -- enable semantic tokens (better highlighting)
    if client.server_capabilities.semanticTokensProvider then
      vim.lsp.semantic_tokens.start(bufnr, client.id)
    end
  end,
}

jdtls.start_or_attach(config)
