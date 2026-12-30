-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.mason = {
  pkgs = {
    "jdtls",
    "java-debug-adapter",
    "java-test",
  },
}

M.base46 = {
  theme = "catppuccin",
  integrations = { "render-markdown" },
}

M.ui = {
  statusline = { theme = "minimal", separator_style = "round" },
  telescope = { style = "bordered" },
}

return M
