-- ash: grigio scuro quasi senza colore, dallo screenshot dell'autore (23/12/2026, codice Rust).
-- Testo bianco, nomi di moduli/funzioni/campi in grigio, tipi e operatori giallo pallido.
-- Font Iosevka SemiBold (kitty_themes.lua); barra in alto in options_bar.lua, barra in basso in plugins/ui.lua.
local p = {
  bg     = "#222222",
  white  = "#eeeeee",  -- punteggiatura, parametri, variabili
  fg     = "#dcdcdc",  -- parole chiave, tipi base
  grey   = "#aaa7ab",  -- moduli, funzioni, campi
  type   = "#e6e4b0",  -- tipi, operatori, avvisi
  linenr = "#969696",
  match  = "#585858",
  eob    = "#2d3330",
  border = "#a19f9c",
  tan    = "#a4988c",  -- numero della scheda; riusato per le stringhe
  slate  = "#404448",  -- riquadro del nome del file
  -- non compaiono nello screenshot: scelti da me nella stessa gamma
  comment = "#757375",
  select  = "#3d4144",
  float   = "#292929",
  error   = "#d98e84",
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.background = "dark"
vim.g.colors_name = "ash"

local function set(spec, groups)
  for _, g in ipairs(groups) do vim.api.nvim_set_hl(0, g, spec) end
end

-- ===== interfaccia =====
set({ fg = p.white, bg = p.bg }, { "Normal", "NormalNC", "TelescopeNormal", "NeoTreeNormal", "NeoTreeNormalNC" })
set({ fg = p.white, bg = p.float }, { "NormalFloat", "Pmenu", "FloatTitle" })
set({ fg = p.match, bg = p.float }, { "FloatBorder" })
set({}, { "CursorLine" })                                  -- la riga corrente non è evidenziata
set({ bg = p.float }, { "CursorColumn", "ColorColumn", "PmenuSbar", "TabLineFill" })
set({ bg = p.select }, { "Visual", "PmenuSel", "QuickFixLine", "NeoTreeCursorLine", "TelescopeSelection" })
set({ bg = p.match }, { "MatchParen", "PmenuThumb" })
set({ fg = p.bg, bg = p.type }, { "Search", "IncSearch", "CurSearch", "Substitute" })
set({ fg = p.linenr }, { "LineNr", "FoldColumn", "Folded", "Conceal" })
set({ fg = p.white }, { "CursorLineNr", "ModeMsg", "MoreMsg", "Question" })
set({ fg = p.eob }, { "EndOfBuffer", "NonText", "Whitespace", "SpecialKey" })
set({ fg = p.bg, bg = p.bg }, { "NeoTreeEndOfBuffer" })
set({ fg = p.border, bg = p.bg }, { "WinSeparator", "VertSplit", "NeoTreeWinSeparator" })
set({ fg = p.match, bg = p.bg }, { "TelescopeBorder" })
set({ bg = p.bg }, { "SignColumn" })
set({ fg = p.grey, bg = p.bg }, { "StatusLine", "StatusLineNC", "WinBar", "WinBarNC", "TabLine", "NeoTreeTabInactive" })
set({ fg = p.white, bg = p.bg }, { "TabLineSel", "NeoTreeTabActive" })
set({ fg = p.bg, bg = p.white }, { "Cursor" })
-- pezzi della barra in alto
set({ bg = p.bg }, { "TabLineFill", "AshBar" })
set({ fg = "#3a3836", bg = "#d8d4d0" }, { "AshMode" })
set({ fg = p.fg, bg = p.bg }, { "AshBranch" })
set({ fg = "#e4e9eb", bg = p.slate }, { "AshFile" })
set({ fg = "#4a443e", bg = p.tan }, { "AshTab" })
set({ fg = p.linenr, bg = p.bg }, { "AshTabOther" })
set({ fg = p.white }, { "Title", "NeoTreeRootName", "NeoTreeFileName" })
set({ fg = p.type }, { "Directory", "NeoTreeDirectoryName", "NeoTreeDirectoryIcon", "TelescopeMatching", "NeoTreeGitModified", "NeoTreeGitUntracked" })
set({ fg = p.comment }, { "NeoTreeDotfile", "NeoTreeExpander" })

-- ===== avvisi: giallo pallido e sottolineati, come nello screenshot =====
set({ fg = p.type }, { "DiagnosticWarn", "WarningMsg", "Changed" })
set({ fg = p.grey }, { "DiagnosticInfo", "DiagnosticHint" })
set({ fg = p.error }, { "DiagnosticError", "ErrorMsg", "Error", "Removed" })
set({ fg = p.white }, { "Added" })
set({ underline = true, sp = p.type }, { "DiagnosticUnderlineWarn" })
set({ underline = true, sp = p.grey }, { "DiagnosticUnderlineInfo", "DiagnosticUnderlineHint" })
set({ underline = true, sp = p.error }, { "DiagnosticUnderlineError" })
set({ bg = "#2f352c" }, { "DiffAdd" })
set({ bg = "#3a2a28" }, { "DiffDelete" })
set({ bg = p.select }, { "DiffChange", "DiffText" })

-- ===== sintassi =====
set({ fg = p.white }, {
  "Identifier", "Delimiter", "Special", "Macro", "Debug",
  "@variable", "@variable.parameter", "@punctuation", "@punctuation.bracket", "@punctuation.delimiter", "@punctuation.special",
  "@function.macro", "@constant.macro", "@constructor.variant", "@none",
})
set({ fg = p.fg }, {
  "Statement", "Keyword", "Conditional", "Repeat", "Label", "Exception", "StorageClass", "Structure", "Typedef",
  "PreProc", "Include", "Define", "PreCondit", "Tag",
  "@keyword", "@keyword.conditional", "@keyword.conditional.ternary", "@keyword.repeat", "@keyword.return", "@keyword.import",
  "@keyword.type", "@keyword.modifier", "@keyword.function", "@keyword.operator", "@keyword.directive", "@keyword.directive.define",
  "@keyword.exception", "@type.builtin", "@boolean", "@constant.builtin", "@label", "@tag",
  "Boolean",
})
set({ fg = p.grey }, {
  "Function", "@function", "@function.call", "@function.method", "@function.method.call", "@function.builtin",
  "@module", "@module.builtin", "@variable.member", "@property", "@variable.builtin", "@attribute", "@attribute.builtin", "@tag.attribute",
})
set({ fg = p.type }, {
  "Type", "Operator", "Constant", "Number", "Float",
  "@type", "@type.definition", "@constructor", "@operator", "@constant", "@number", "@number.float",
})
set({ fg = p.tan }, {
  "String", "Character", "SpecialChar",
  "@string", "@string.escape", "@string.special", "@character", "@character.special", "@markup.raw",
})
set({ fg = p.comment }, { "Comment", "@comment", "@comment.documentation", "@markup.quote" })
set({ fg = p.type }, { "Todo", "@comment.todo", "@markup.heading" })
set({ fg = p.type, underline = true }, { "Underlined", "@markup.link", "@markup.link.url" })
set({ bold = true }, { "@markup.strong" })
set({ italic = true }, { "@markup.italic" })
set({ fg = p.fg }, { "texCmd", "texCmdEnv" })
set({ fg = p.type }, { "texEnvArgName", "texMathZone" })
