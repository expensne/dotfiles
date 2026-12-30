local map = vim.keymap.set

-- Splitting
map({ "n", "v" }, "<leader>v", "<C-w>v", { desc = "Split Vertically" })
map({ "n", "v" }, "<leader>s", "<C-w>s", { desc = "Split Horizontally" })

map("n", "<M-Up>", ":resize +10<CR>", { desc = "Increase height" })
map("n", "<M-Down>", ":resize -10<CR>", { desc = "Decrease height" })
map("n", "<M-Right>", ":vertical resize -10<CR>", { desc = "Decrease width" })
map("n", "<M-Left>", ":vertical resize +10<CR>", { desc = "Increase width" })
