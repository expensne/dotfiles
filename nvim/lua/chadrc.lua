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
  hl_add = {
    RenderMarkdownH1Bg = { bg = { "black", "red", 18 }, bold = true },
    RenderMarkdownH2Bg = { bg = { "black", "orange", 18 }, bold = true },
    RenderMarkdownH3Bg = { bg = { "black", "yellow", 18 }, bold = true },
    RenderMarkdownH4Bg = { bg = { "black", "green", 18 } },
    RenderMarkdownH5Bg = { bg = { "black", "blue", 18 } },
    RenderMarkdownH6Bg = { bg = { "black", "purple", 18 } },
    MiniIndentscopeSymbol = { fg = "grey_fg2" },
  },
}

M.ui = {
  statusline = { theme = "minimal", separator_style = "round" },
  telescope = { style = "bordered" },
}

return M
