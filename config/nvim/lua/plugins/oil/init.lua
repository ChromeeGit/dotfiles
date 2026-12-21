vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

require("oil").setup({
  -- Usa oil.nvim come file explorer predefinito al posto di netrw
  default_file_explorer = true,
  view_options = {
    show_hidden = true,
  },
})

vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Apri cartella superiore" })
