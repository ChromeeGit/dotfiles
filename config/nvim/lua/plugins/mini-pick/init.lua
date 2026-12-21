vim.pack.add({ "https://github.com/echasnovski/mini.pick" })

local pick = require("mini.pick")
pick.setup()

local map = vim.keymap.set
-- Cerca file nella cartella corrente (:pwd)
map("n", "<leader>ff", "<cmd>Pick files<CR>", { desc = "Cerca file" })
-- Cerca testo dentro tutti i file della cartella corrente
map("n", "<leader>fg", "<cmd>Pick grep_live<CR>", { desc = "Cerca testo nei file" })
-- Cerca tra i file (buffer) già aperti in questa sessione
map("n", "<leader>fb", "<cmd>Pick buffers<CR>", { desc = "Cerca file aperti" })
-- Cerca file nella config di Neovim ovunque tu sia
map("n", "<leader>fc", function()
  pick.builtin.files({}, { source = { cwd = vim.fn.expand("~/dotfiles/config/nvim") } })
end, { desc = "Cerca nella config Neovim" })
