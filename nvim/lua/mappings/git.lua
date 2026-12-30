local map = vim.keymap.set

-- Git
map("n", "<leader>gl", "<cmd>Gitsigns toggle_linehl<CR>", { desc = "Git: toggle line highlight" })
map("n", "]h", "<cmd>Gitsigns next_hunk<CR>", { desc = "Git: next hunk" })
map("n", "[h", "<cmd>Gitsigns prev_hunk<CR>", { desc = "Git: prev hunk" })

map("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Diffview: Open" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory<CR>", { desc = "Diffview: File history" })
map("n", "<leader>gH", "<cmd>DiffviewFileHistory %<CR>", { desc = "Diffview: Current file history" })
map("n", "<leader>gq", "<cmd>DiffviewClose<CR>", { desc = "Diffview: Close" })
