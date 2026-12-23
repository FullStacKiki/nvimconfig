-- ink: solo nero su bianco, senza colori di sintassi (screenshot dell'autore, 24/12/2026).
-- Le differenze si fanno con inversione, grassetto e sottolineatura: riga del cursore
-- sottolineata, barra in basso e selezione in negativo.
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.background = "light"
vim.g.colors_name = "ink"

local K, W = "#000000", "#ffffff"
local function set(spec, groups)
  for _, g in ipairs(groups) do vim.api.nvim_set_hl(0, g, spec) end
end

-- ogni gruppo già definito (sintassi, treesitter, plugin) perde il colore e lo stile
for name in pairs(vim.api.nvim_get_hl(0, {})) do vim.api.nvim_set_hl(0, name, {}) end

set({ fg = K, bg = W }, { "Normal", "NormalNC", "NormalFloat", "FloatBorder", "Pmenu", "TelescopeNormal", "TelescopeBorder",
  "NeoTreeNormal", "NeoTreeNormalNC", "SignColumn", "FoldColumn", "WinSeparator", "NeoTreeWinSeparator" })
set({ fg = K }, { "LineNr", "EndOfBuffer", "NonText", "SpecialKey", "Whitespace", "Folded", "Conceal", "Directory",
  "Comment", "Constant", "String", "Character", "Number", "Boolean", "Float", "Identifier", "Function", "Statement",
  "Conditional", "Repeat", "Label", "Operator", "Keyword", "Exception", "PreProc", "Include", "Define", "Macro", "PreCondit",
  "Type", "StorageClass", "Structure", "Typedef", "Special", "SpecialChar", "Tag", "Delimiter", "SpecialComment", "Debug",
  "Question", "MoreMsg", "ModeMsg", "DiagnosticInfo", "DiagnosticHint", "DiagnosticWarn", "Added", "Changed",
  "NeoTreeDirectoryName", "NeoTreeDirectoryIcon", "NeoTreeFileName", "NeoTreeFileIcon", "NeoTreeExpander", "NeoTreeDotfile",
  "NeoTreeGitModified", "NeoTreeGitUntracked", "NeoTreeTabInactive", "@variable" })
set({ underline = true }, { "CursorLine", "Underlined", "MatchParen", "@markup.link", "DiagnosticUnderlineError",
  "DiagnosticUnderlineWarn", "DiagnosticUnderlineInfo", "DiagnosticUnderlineHint", "SpellBad" })
set({ fg = K, underline = true }, { "CursorLineNr", "NeoTreeRootName" })
set({ fg = K, bold = true }, { "Title", "FloatTitle", "Todo", "Error", "ErrorMsg", "WarningMsg", "DiagnosticError",
  "TelescopeMatching", "NeoTreeTabActive", "WhichKey", "@markup.heading", "@markup.strong" })
set({ strikethrough = true }, { "Removed" })
set({ fg = W, bg = K }, { "Visual", "Search", "Cursor", "PmenuThumb", "DiffText" })
set({ fg = W, bg = K, bold = true }, { "StatusLine", "PmenuSel", "IncSearch", "CurSearch", "QuickFixLine", "TabLineSel",
  "NeoTreeCursorLine", "TelescopeSelection", "BlinkCmpMenuSelection" })
set({ fg = K, bg = W, underline = true }, { "StatusLineNC", "TabLine", "TabLineFill" })
set({ bg = "#e4e4e4" }, { "DiffAdd", "DiffChange", "DiffDelete" })   -- unico grigio: senza, i diff non si leggono
