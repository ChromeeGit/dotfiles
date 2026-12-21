local opt = vim.opt

-- Numeri di riga
opt.number = true          -- Mostra il numero della riga corrente
-- opt.relativenumber = true  -- Mostra la distanza dalle altre righe (utile per saltare con es. 10j)

-- Appunti e cronologia
opt.clipboard = "unnamedplus" -- Collega copia/incolla (y/p) agli appunti di sistema (Wayland/wl-copy)
opt.undofile = true           -- Mantiene la cronologia di annullamento (u) anche se chiudi e riapri il file

-- Ricerca
opt.ignorecase = true      -- Ignora maiuscole/minuscole quando cerchi con /
opt.smartcase = true       -- ...tranne se scrivi apposta una lettera maiuscola

-- Aspetto e navigazione
opt.signcolumn = "yes"     -- Tiene sempre aperta la colonna a sinistra per evitare "salti" del testo
opt.scrolloff = 8          -- Mantiene sempre 8 righe di margine sopra/sotto il cursore mentre scorri
opt.updatetime = 250       -- Rende più reattivi gli aggiornamenti interni (es. diagnostica e git)

-- Indentazione (2 spazi invece del tab, standard per Nix e Lua)
opt.expandtab = true       -- Trasforma il tasto Tab in spazi
opt.shiftwidth = 2         -- Larghezza dell'indentazione automatica
opt.tabstop = 2            -- Quanti spazi vale un Tab

-- Sostituisce i simboli "~" dopo l'ultima riga con spazi vuoti
vim.opt.fillchars:append({ eob = " " })

-- Riduce al minimo lo spazio a sinistra prima del testo
vim.opt.numberwidth = 1    -- restringe la colonna dei numeri di riga (il default è 4)
vim.opt.signcolumn = "no"  -- rimuove la colonna laterale riservata a segni Git/errori
vim.opt.foldcolumn = "0"   -- assicura che la colonna dei fold sia disattivata
