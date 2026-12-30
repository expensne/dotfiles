local map = vim.keymap.set

-- Markdown
map("n", "<leader>mdp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Markdown: Preview Toggle" })

-- Mermaid
map("n", "<leader>mmp", "<cmd>MermaidPreview<CR>", { desc = "Mermaid: Preview" })
