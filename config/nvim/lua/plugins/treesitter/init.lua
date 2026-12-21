-- 1. Aggiorna i parser automaticamente quando vim.pack installa o aggiorna il plugin
--    (va messo prima di vim.pack.add per intercettare anche la prima installazione)
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

-- 2. Scarica e carica nvim-treesitter tramite vim.pack
vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

-- 3. Scarica e compila i parser dei linguaggi che usi di più
--    (l'installazione avviene in background e salta quelli già presenti)
require("nvim-treesitter").install({
  "lua",
  "nix",
  "qmljs",
  "bash",
  "json",
  "markdown",
})

-- 4. Collega il parser "qmljs" ai file riconosciuti come filetype "qml"
vim.treesitter.language.register("qmljs", "qml")

-- 5. Attiva l'evidenziazione nativa di Neovim su ogni file che ha un parser pronto
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
