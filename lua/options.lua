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
local function decorate(win)
  local buf = vim.api.nvim_win_get_buf(win)
  local file = vim.bo[buf].buftype == ""
  local ember = vim.g.colors_name == "ember"
  vim.wo[win].statuscolumn = not file and "" or ember and numbers or tilde
  vim.wo[win].number = file and ember
  if vim.bo[buf].filetype ~= "neo-tree" then
    vim.wo[win].winbar = (file and ember and vim.api.nvim_buf_get_name(buf) ~= "") and filebar or ""
  end
end
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType", "TermOpen" }, {
  callback = function() decorate(vim.api.nvim_get_current_win()) end,
})
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    for _, w in ipairs(vim.api.nvim_list_wins()) do decorate(w) end
  end,
})
