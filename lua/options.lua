local o = vim.opt

-- Aspetto minimal
o.cursorline = true
o.laststatus = 3          -- una sola status bar in fondo (la disegna lualine)
o.showmode = false        -- il modo lo mostra già il colore della barra
o.showtabline = 0         -- niente tabline
-- tratti "a penna": separatori tratteggiati, bordi arrotondati
o.fillchars = { eob = "~", vert = "┊", horiz = "┄", fold = "┄" }
o.winborder = "rounded"
o.signcolumn = "no"
o.termguicolors = true
o.wrap = false
o.scrolloff = 6
o.sidescrolloff = 8

-- Indentazione: 2 spazi
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.smartindent = true
o.shiftround = true

-- Ricerca
o.ignorecase = true
o.smartcase = true

-- Finestre e buffer
o.splitright = true
o.splitbelow = true
o.splitkeep = "screen"
o.confirm = true          -- chiede di salvare invece di dare errore
o.undofile = true
o.updatetime = 250
o.timeoutlen = 400
o.mouse = "a"

-- :find cerca in tutte le sottocartelle (Spazio ff, con Tab per completare)
o.path:append("**")
o.wildignore:append({ "*/node_modules/*", "*/.git/*", "*/target/*", ".DS_Store" })

-- Appunti di sistema: y / d / p usano gli stessi appunti del resto del Mac
o.clipboard = "unnamedplus"

-- ~ a sinistra di ogni riga, anche di quelle con contenuto (solo nei file, non in tree/terminale).
-- Col tema ember invece: numeri di riga e, in alto, il nome del file in un riquadro (winbar).
local tilde = "%#EndOfBuffer#%{v:virtnum == 0 ? '~' : ' '} "
local numbers = " %=%{v:virtnum == 0 ? v:lnum : ''} "
local filebar = "%#EmberFile# %{v:lua.require'options_bar'.path()} %#WinBar#%m"
o.statuscolumn = tilde
-- Col tema vscode: numeri larghi, linguette in alto, breadcrumb e guide di indentazione (│).
local vsnumbers = "   %=%{v:virtnum == 0 ? v:lnum : ''}    "
local normal = { wrap = vim.o.wrap, linebreak = vim.o.linebreak, breakindent = vim.o.breakindent }   -- valori senza ink
local function decorate(win)
  local buf = vim.api.nvim_win_get_buf(win)
  local file = vim.bo[buf].buftype == ""
  local ember = vim.g.colors_name == "ember"
  local vscode = vim.g.colors_name == "vscode" or vim.g.colors_name == "sublime"
  local ink = vim.g.colors_name == "ink"   -- numeri semplici, righe lunghe a capo
  local ash = vim.g.colors_name == "ash"   -- numeri relativi di vim, quello corrente a sinistra
  vim.wo[win].statuscolumn = (not file or ash or ink) and "" or ember and numbers or vscode and vsnumbers or tilde
  vim.wo[win].number = file and (ember or vscode or ash or ink)
  if file and ink then
    vim.wo[win].wrap, vim.wo[win].linebreak, vim.wo[win].breakindent = true, true, true
    vim.w[win].ink = true
  elseif vim.w[win].ink then   -- si torna com'era solo dove l'aveva cambiato ink
    vim.wo[win].wrap, vim.wo[win].linebreak, vim.wo[win].breakindent = normal.wrap, normal.linebreak, normal.breakindent
    vim.w[win].ink = nil
  end
  vim.wo[win].relativenumber = file and ash
  vim.wo[win].list = file and vscode
  vim.wo[win].listchars = vim.g.colors_name == "sublime" and "space:·,tab:→ ,nbsp:␣"
    or vscode and "tab:│ ,leadmultispace:│ ,trail: ,nbsp:␣" or vim.o.listchars
  if vim.bo[buf].filetype ~= "neo-tree" then
    local named = file and vim.api.nvim_buf_get_name(buf) ~= ""
    vim.wo[win].winbar = (named and ember) and filebar or ""   -- vscode: il nome è già nella linguetta
  end
end
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType", "TermOpen" }, {
  callback = function() decorate(vim.api.nvim_get_current_win()) end,
})
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    local vscode = vim.g.colors_name == "vscode" or vim.g.colors_name == "sublime"
    local ash = vim.g.colors_name == "ash"
    vim.o.showtabline = (vscode or ash) and 2 or 0
    vim.o.cmdheight = (vscode or ash) and 0 or 1   -- vscode: barra di stato attaccata al fondo
    vim.o.tabline = vscode and "%!v:lua.require'options_bar'.tabline()"
      or ash and "%!v:lua.require'options_bar'.ash()" or ""
    for _, w in ipairs(vim.api.nvim_list_wins()) do decorate(w) end
  end,
})
