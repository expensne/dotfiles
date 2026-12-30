local map = vim.keymap.set

-- Splitting
map({ "n", "v" }, "<leader>v", "<C-w>v", { desc = "Split Vertically" })
map({ "n", "v" }, "<leader>s", "<C-w>s", { desc = "Split Horizontally" })

map("n", "<M-Up>", ":resize +10<CR>", { desc = "Increase height" })
map("n", "<M-Down>", ":resize -10<CR>", { desc = "Decrease height" })
map("n", "<M-Right>", ":vertical resize -10<CR>", { desc = "Decrease width" })
map("n", "<M-Left>", ":vertical resize +10<CR>", { desc = "Increase width" })

-- Vim-Tmux Nav
map("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "Navigate left" })
map("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "Navigate down" })
map("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "Navigate up" })
map("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "Navigate right" })
