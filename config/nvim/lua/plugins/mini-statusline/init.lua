vim.pack.add({ "https://github.com/echasnovski/mini.statusline" })

local statusline = require("mini.statusline")

-- Bordi inclinati paralleli "/" (codici Nerd Font / Powerline)
local sep_left = vim.fn.nr2char(0xe0bc)  -- uscita badge sinistro (/)
local sep_right = vim.fn.nr2char(0xe0ba) -- entrata badge destro (/)

-- Colori della fascia centrale
local bar_bg = 236  -- sfondo grigio scuro continuo fisso
local fg_dir = 243  -- fallback grigio per il path se Comment non espone ctermfg
local fg_file = 15  -- bianco per il nome del file
local fg_dim = 243  -- grigio fisso per Git
local badge_fg = 16 -- nero fisso (#000000) per il testo nei badge (indipendente dal tema)

-- Colori vivi ed equilibrati per modalità e posizione (scala 256 colori: non seguono il tema)
local mode_hl_bg = {
  MiniStatuslineModeNormal  = 39,  -- azzurro vivo
  MiniStatuslineModeInsert  = 83,  -- verde brillante
  MiniStatuslineModeVisual  = 171, -- viola/magenta acceso
  MiniStatuslineModeReplace = 203, -- rosso vivo
  MiniStatuslineModeCommand = 220, -- giallo oro
  MiniStatuslineModeOther   = 44,  -- ciano vivo
}

local function apply_statusline_hl()
  -- Legge il colore effettivo dei commenti (usa fg_dir solo come fallback se vuoto)
  -- Se preferisci seguire i numeri di linea, sostituisci "Comment" con "LineNr"
  local ref_hl = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  local path_fg = ref_hl.ctermfg or fg_dir

  -- cterm = {} azzera eventuali attributi "reverse" ereditati dal tema base
  vim.api.nvim_set_hl(0, "StatusLine", { ctermfg = fg_file, ctermbg = bar_bg, cterm = {} })
  vim.api.nvim_set_hl(0, "StatusLineNC", { ctermfg = 8, ctermbg = "NONE", cterm = {} })
  vim.api.nvim_set_hl(0, "MiniStatuslinePath", { ctermfg = path_fg, ctermbg = bar_bg, cterm = {} })
  vim.api.nvim_set_hl(0, "MiniStatuslineFilename", { ctermfg = fg_file, ctermbg = bar_bg, bold = true, cterm = { bold = true } })
  vim.api.nvim_set_hl(0, "MiniStatuslineDevinfo", { ctermfg = fg_dim, ctermbg = bar_bg, cterm = {} })

  -- Badge modalità/posizione + triangolini inclinati raccordati al grigio scuro
  for group, color in pairs(mode_hl_bg) do
    vim.api.nvim_set_hl(0, group, { ctermfg = badge_fg, ctermbg = color, bold = true, cterm = { bold = true } })
    vim.api.nvim_set_hl(0, group .. "Sep", { ctermfg = color, ctermbg = bar_bg, cterm = {} })
  end
end

-- Separa la cartella/path dal nome del file (bianco)
local function split_path(buf)
  local name = vim.api.nvim_buf_get_name(buf)
  if name == "" then
    return "", "[No Name]"
  end

  local rel = vim.fn.fnamemodify(name, ":.")
  if vim.bo[buf].buftype ~= "" then
    return "", rel:gsub("%%", "%%%%")
  end

  local dir = vim.fn.fnamemodify(rel, ":h")
  local file = vim.fn.fnamemodify(rel, ":t")
  if dir == "." then
    return "", file:gsub("%%", "%%%%")
  end

  local prefix = dir:sub(-1) == "/" and dir or (dir .. "/")
  return prefix:gsub("%%", "%%%%"), file:gsub("%%", "%%%%")
end

statusline.setup({
  use_icons = false,
  content = {
    active = function()
      local win = (vim.g.statusline_winid and vim.g.statusline_winid ~= 0)
        and vim.g.statusline_winid
        or vim.api.nvim_get_current_win()
      local buf = vim.api.nvim_win_get_buf(win)

      local mode, mode_hl = statusline.section_mode({ trunc_width = 80 })
      local sep_hl = mode_hl .. "Sep"
      mode = mode:upper()

      local dir_part, file_part = split_path(buf)
      local git = statusline.section_git({ trunc_width = 40 })
      local git_part = git ~= "" and (" " .. git) or ""
      local location = "%l:%c"

      return table.concat({
        "%#", mode_hl, "#  ", mode, "  ",
        "%#", sep_hl, "#", sep_left,
        "%#MiniStatuslineDevinfo#", git_part,
        "%#MiniStatuslinePath# %<", dir_part,
        "%#MiniStatuslineFilename#", file_part, "%m%r ",
        "%=",
        "%#", sep_hl, "#", sep_right,
        "%#", mode_hl, "# ", location, " ",
        "%*",
      })
    end,
    inactive = function()
      return "%#StatusLineNC# %<%f%m%r %=%l:%c "
    end,
  },
})

local augroup = vim.api.nvim_create_augroup("CustomMiniStatusline", { clear = true })

apply_statusline_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = apply_statusline_hl,
})

-- Forza il ridisegno immediato della barra su ogni cambio modalità
vim.api.nvim_create_autocmd("ModeChanged", {
  group = augroup,
  pattern = "*",
  callback = function()
    vim.schedule(function()
      pcall(vim.cmd, "redrawstatus")
    end)
  end,
})

vim.opt.showmode = false
