local M = {}

M.opts = {
  heading = {
    -- only highlight the heading text width, not the full line
    width = "block",
    -- remove sign column indicators
    sign = false,
    backgrounds = {
      "RenderMarkdownH1Bg",
      "RenderMarkdownH2Bg",
      "RenderMarkdownH3Bg",
      "RenderMarkdownH4Bg",
      "RenderMarkdownH5Bg",
      "RenderMarkdownH6Bg",
    },
  },
  -- tone down code block background
  code = {
    sign = false,
    width = "block",
  },
}

return M
