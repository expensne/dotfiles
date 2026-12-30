local map = vim.keymap.set

map("n", "gi", function()
  vim.lsp.buf.implementation()
end, { desc = "LSP: Go to implementation" })
map("n", "<leader>fr", "<cmd>Telescope lsp_references<CR>", { desc = "LSP: Find references" })

-- LSP
-- vim.keymap.set({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
map({ "n", "x" }, "<leader>ca", function()
  vim.lsp.buf.code_action { context = { diagnostics = {} } }
end, { desc = "Code Action" })
-- vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename" })
map("n", "<leader>cr", function()
  vim.lsp.buf.rename()
end, { desc = "Rename" })
