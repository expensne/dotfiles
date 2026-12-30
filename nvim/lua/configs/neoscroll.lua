local M = {}

M.opts = {
  mappings = {},
  hide_cursor = true,
  stop_eof = true,
  easing = "quadratic",
}

function M.config(_, opts)
  local neoscroll = require "neoscroll"
  neoscroll.setup(opts)

  for key, scroll in pairs {
    ["<C-u>"] = neoscroll.ctrl_u,
    ["<C-d>"] = neoscroll.ctrl_d,
    ["<C-b>"] = neoscroll.ctrl_b,
    ["<C-f>"] = neoscroll.ctrl_f,
  } do
    vim.keymap.set({ "n", "v", "x" }, key, function()
      scroll { duration = 500 }
    end)
  end
end

return M
