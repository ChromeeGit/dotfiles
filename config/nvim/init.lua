vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disabilita il file explorer base (netrw)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.options")
require("config.keymaps")
require("config.colors")

require("plugins.oil")
require("plugins.which-key")
require("plugins.mini-pick")
require("plugins.treesitter")
require("plugins.mini-statusline")
require("plugins.mini-pairs")
require("plugins.gitsigns")
