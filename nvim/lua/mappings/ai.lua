local map = vim.keymap.set

-- Copilot
map("n", "<leader>cpt", function()
  local status = vim.fn["copilot#Enabled"]()
  if status == 1 then
    vim.cmd "Copilot disable"
  else
    -- vim.cmd "Copilot setup"
    vim.cmd "Copilot enable"
  end
end, { desc = "Copilot: Toggle" })

-- Suggestions
map("i", "<C-l>", 'copilot#Accept("\\<CR>")', { expr = true, replace_keycodes = false })
map("i", "<C-]>", "copilot#Next()", { expr = true, silent = true, desc = "Copilot Next" })
map("i", "<C-[>", "copilot#Previous()", { expr = true, silent = true, desc = "Copilot Prev" })

-- Chat (code companion)
map({ "n", "v" }, "<leader>ccc", "<cmd>CodeCompanionChat Toggle<CR>", { desc = "Code Companion Chat" })
map({ "n", "v" }, "<leader>cca", "<cmd>CodeCompanionActions<CR>", { desc = "Code Companion Actions" })
