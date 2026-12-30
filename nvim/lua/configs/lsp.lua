require("nvchad.configs.lspconfig").defaults()

local servers = {
  -- Web
  "html",
  "cssls",
  "jsonls",
  -- Angular/TS
  "angularls",
  "vtsls",
  -- Python
  "pyright",
  "ruff",
  "mypy",
  -- Rust
  "rust-analyzer",
  -- Java / Spring: jdtls is managed by nvim-jdtls via ftplugin/java.lua
}

vim.lsp.enable(servers)
