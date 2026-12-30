local map = vim.keymap.set

-- Terminal
map("n", "<leader>S", function()
  require("nvchad.term").new { pos = "sp" }
end, { desc = "terminal new horizontal term" })

map("n", "<leader>V", function()
  require("nvchad.term").new { pos = "vsp" }
end, { desc = "terminal new vertical term" })

map({ "n", "t" }, "<C-p>", function()
  require("nvchad.term").toggle { pos = "float", id = "ftoggleTerm" }
end, { desc = "terminal toggleable floating term" })

-- Make it more like IntelliJ
-- map({ "n", "t" }, "<C-p>", function()
--   require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
-- end, { desc = "terminal toggleable horizontal term" })
