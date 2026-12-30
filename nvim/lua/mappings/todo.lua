local map = vim.keymap.set

-- Todo comments
map("n", "<leader>ft", "<cmd>TodoTelescope<CR>", { desc = "Find: TODOs" })
map("n", "]t", function() require("todo-comments").jump_next() end, { desc = "Todo: next" })
map("n", "[t", function() require("todo-comments").jump_prev() end, { desc = "Todo: prev" })
