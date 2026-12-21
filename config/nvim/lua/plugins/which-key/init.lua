vim.pack.add({ "https://github.com/folke/which-key.nvim" })

require("which-key").setup({
  -- Mostra il pannello dopo 300ms di attesa (abbastanza rapido ma non invasivo)
  delay = 300,
  -- Disabilita le icone extra per mantenere lo stile minimalista senza plugin di icone
  icons = {
    mappings = false,
  },
})
