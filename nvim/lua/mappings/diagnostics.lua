local map = vim.keymap.set

-- Trouble
map("n", "<leader>tx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Trouble: Workspace diagnostics" })
map("n", "<leader>tb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Trouble: Buffer diagnostics" })
map("n", "<leader>ts", "<cmd>Trouble symbols toggle<CR>", { desc = "Trouble: Symbols" })
map("n", "<leader>tl", "<cmd>Trouble lsp toggle<CR>", { desc = "Trouble: LSP definitions/refs" })
