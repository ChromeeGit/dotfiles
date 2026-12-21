local map = vim.keymap.set

-- Spegne l'evidenziazione della ricerca premendo Esc in modalità Normale ("n")
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Mantiene la selezione in modalità Visuale ("v") quando indenti con < o >
map("v", "<", "<gv")
map("v", ">", ">gv")
