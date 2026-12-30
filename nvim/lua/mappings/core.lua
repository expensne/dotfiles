local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("i", "jj", "<ESC>")

map("n", "Y", "y$")
map("n", "<leader>d", "_d", { desc = "Delete without yank" })
map("v", "<leader>d", "_d", { desc = "Delete without yank" })
map("n", "<leader>D", "_D", { desc = "Delete to end of line without yank" })
map("v", "<leader>D", "_D", { desc = "Delete to end of line without yank" })
-- map("v", "<leader>p", "_dP", { desc = "Paste without yank" })
map("x", "<leader>p", [["_dP]], { desc = "Paste without yank" })

-- Go back/forward
map("n", "gb", "<C-o>", { desc = "Go back" })
map("n", "gf", "<C-i>", { desc = "Go forward" })
