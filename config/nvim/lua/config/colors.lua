-- Disabilita i colori RGB a 24-bit così Neovim segue la palette ANSI (0-15) del terminale
vim.opt.termguicolors = false

local function set(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function apply_colors()
  -- Mantiene trasparente lo sfondo del terminale senza sovrascrivere il colore testo di default
  local transparent = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "SignColumn",
    "EndOfBuffer",
  }
  for _, group in ipairs(transparent) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, group, hl)
  end

  -- Neutri fissi coordinati con la barra grigia (bar_bg = 236) della statusline
  set("WinSeparator", { ctermfg = 239, ctermbg = "NONE", cterm = {} })
  set("VertSplit",    { link = "WinSeparator" })
  set("CursorLine",   { ctermbg = 235, cterm = {} })
  set("CursorLineNr", { ctermfg = 15, ctermbg = 235, bold = true, cterm = { bold = true } })
  set("ColorColumn",  { ctermbg = 235, cterm = {} })
  set("Visual",       { ctermbg = 238, cterm = {} })
  set("VisualNOS",    { link = "Visual" })
  set("Folded",       { ctermfg = 247, ctermbg = 235, cterm = {} })

  -- Comment e LineNr sullo stesso grigio 247 (letto automaticamente da mini-statusline per il path)
  -- Se vuoi anche questi agganciati al tema del terminale, sostituisci 247 con 8
  set("Comment", { ctermfg = 247, cterm = {} })
  set("LineNr",  { ctermfg = 247, cterm = {} })

  -- Menu e tabline: sfondo neutro 236 come la statusline, selezione dinamica (ANSI 4)
  set("Pmenu",       { ctermfg = 15, ctermbg = 236, cterm = {} })
  set("PmenuSel",    { ctermfg = 0, ctermbg = 4, bold = true, cterm = { bold = true } })
  set("PmenuSbar",   { ctermbg = 236, cterm = {} })
  set("PmenuThumb",  { ctermbg = 247, cterm = {} })
  set("TabLine",     { ctermfg = 247, ctermbg = 236, cterm = {} })
  set("TabLineSel",  { ctermfg = 0, ctermbg = 4, bold = true, cterm = { bold = true } })
  set("TabLineFill", { ctermbg = 236, cterm = {} })

  -- Ricerca e parentesi: usano indici ANSI dinamici (3)
  set("MatchParen", { ctermfg = 3, ctermbg = 238, bold = true, cterm = { bold = true } })
  set("Search",     { ctermfg = 3, ctermbg = 238, cterm = {} })
  set("CurSearch",  { ctermfg = 0, ctermbg = 3, bold = true, cterm = { bold = true } })
  set("IncSearch",  { link = "CurSearch" })

  -- Diagnostica pronta per LSP su colori ANSI dinamici (0-15)
  set("DiagnosticError", { ctermfg = 1, cterm = {} })
  set("DiagnosticWarn",  { ctermfg = 3, cterm = {} })
  set("DiagnosticInfo",  { ctermfg = 4, cterm = {} })
  set("DiagnosticHint",  { ctermfg = 6, cterm = {} })
  set("DiagnosticOk",    { ctermfg = 2, cterm = {} })
end

local augroup = vim.api.nvim_create_augroup("CustomColors", { clear = true })

vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = apply_colors,
})

-- Tema base integrato: la sintassi resta libera di seguire i colori ANSI del terminale
vim.cmd.colorscheme("default")
