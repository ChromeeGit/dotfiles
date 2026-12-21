vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

local gitsigns = require("gitsigns")

local function apply_gitsigns_hl()
  -- Colori ANSI dinamici (seguono il tema del terminale / matugen)
  local groups = {
    GitSignsAdd            = 2, -- verde: righe aggiunte
    GitSignsAddNr          = 2,
    GitSignsChange         = 3, -- giallo: righe modificate
    GitSignsChangeNr       = 3,
    GitSignsChangedelete   = 3,
    GitSignsChangedeleteNr = 3,
    GitSignsDelete         = 1, -- rosso: righe rimosse
    GitSignsDeleteNr       = 1,
    GitSignsTopdelete      = 1,
    GitSignsTopdeleteNr    = 1,
    GitSignsUntracked      = 6, -- ciano: file non tracciati
    GitSignsUntrackedNr    = 6,
  }

  for group, color in pairs(groups) do
    vim.api.nvim_set_hl(0, group, { ctermfg = color, ctermbg = "NONE", cterm = {} })
  end
end

gitsigns.setup({
  -- Colora i numeri di riga lasciando pulito il margine sinistro
  signcolumn = false,
  numhl = true,
  linehl = false,
  current_line_blame = false,

  on_attach = function(bufnr)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    -- Navigazione tra le modifiche (preserva il comportamento in diff mode)
    map("n", "]c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gitsigns.nav_hunk("next")
      end
    end, "Git: modifica successiva")

    map("n", "[c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gitsigns.nav_hunk("prev")
      end
    end, "Git: modifica precedente")

    -- Azioni rapide sul blocco corrente (visibili in which-key)
    map("n", "<leader>hs", gitsigns.stage_hunk, "Git: stage modifica")
    map("n", "<leader>hr", gitsigns.reset_hunk, "Git: annulla modifica")
    map("n", "<leader>hp", gitsigns.preview_hunk, "Git: anteprima modifica")
    map("n", "<leader>hb", function()
      gitsigns.blame_line({ full = true })
    end, "Git: blame riga")
    map("n", "<leader>hd", gitsigns.diffthis, "Git: diff file")
  end,
})

local augroup = vim.api.nvim_create_augroup("CustomGitsigns", { clear = true })

apply_gitsigns_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = apply_gitsigns_hl,
})
