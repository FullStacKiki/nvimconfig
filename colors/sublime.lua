-- sublime: editor chiaro su macOS, colori dallo screenshot dell'autore (fondo bianco,
-- parole chiave cremisi, stringhe indaco, tipi blu, spazi visibili come puntini).
-- Menlo (il font di Sublime su Mac); linguette in alto e barra in basso come per vscode.
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.background = "light"
vim.g.colors_name = "sublime"

local c = {
  bg = "#ffffff", fg = "#333333", grey = "#969696", gutter = "#a9a9a9",
  line = "#f2f4f6", sel = "#d8dcdf", guide = "#c4c4c4", bar = "#e7e9eb", bar_fg = "#5a5d61",
  -- colori dello screenshot di riferimento (21/12/2026)
  kw = "#e3003a",      -- parole chiave e tipi base: #include, typedef, struct, char, long
  str = "#1a0fae",     -- stringhe, <stdio.h>, numeri
  type = "#0050f0",    -- tipi definiti dall'utente (uint64_t)
  def = "#7c00f5",     -- nomi appena definiti (typedef … uint64_t, funzioni)
  blue = "#0050f0", cyan = "#7c00f5", green = "#1a0fae", orange = "#1a0fae", orange2 = "#c76b00",
  pink = "#e3003a", red = "#e3003a", red2 = "#333333", brown = "#333333", yellow = "#fbe38e",
}
local function hl(g, v) vim.api.nvim_set_hl(0, g, v) end

-- editor
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = "#f3f5f6" })
hl("FloatBorder", { fg = c.sel, bg = "#f3f5f6" })
hl("FloatTitle", { fg = c.fg, bg = "#f3f5f6", bold = true })
hl("CursorLine", { bg = c.line })
hl("CursorColumn", { bg = c.line })
hl("ColorColumn", { bg = c.line })
hl("LineNr", { fg = c.gutter })
hl("CursorLineNr", { fg = c.fg })
hl("SignColumn", { bg = c.bg })
hl("FoldColumn", { fg = c.gutter, bg = c.bg })
hl("Folded", { fg = c.grey, bg = c.line })
hl("Visual", { bg = c.sel })
hl("Search", { fg = c.fg, bg = c.yellow })
hl("IncSearch", { fg = c.fg, bg = "#f7c96b" })
hl("CurSearch", { fg = c.fg, bg = "#f7c96b" })
hl("MatchParen", { fg = c.orange2, underline = true, bold = true })
hl("Whitespace", { fg = c.guide })   -- puntini degli spazi
hl("NonText", { fg = c.guide })
hl("EndOfBuffer", { fg = c.bg })
hl("WinSeparator", { fg = c.sel })
hl("VertSplit", { fg = c.sel })
hl("Pmenu", { fg = c.fg, bg = "#f0f2f3" })
hl("PmenuSel", { fg = c.fg, bg = c.sel })
hl("PmenuSbar", { bg = "#f0f2f3" })
hl("PmenuThumb", { bg = c.sel })
hl("StatusLine", { fg = c.bar_fg, bg = c.bar })
hl("StatusLineNC", { fg = c.grey, bg = c.bar })
hl("WinBar", { fg = c.bar_fg, bg = c.bg })
hl("WinBarNC", { fg = c.grey, bg = c.bg })
hl("Title", { fg = c.fg, bold = true })
hl("Directory", { fg = c.blue })
hl("ErrorMsg", { fg = c.red })
hl("WarningMsg", { fg = c.orange2 })
hl("MoreMsg", { fg = c.cyan })
hl("Question", { fg = c.cyan })
hl("ModeMsg", { fg = c.fg })
hl("SpecialKey", { fg = c.gutter })
hl("Conceal", { fg = c.grey })
hl("QuickFixLine", { bg = c.line })
hl("DiffAdd", { bg = "#e3f6e1" })
hl("DiffDelete", { bg = "#f8e2e3" })
hl("DiffChange", { bg = "#fdf0de" })
hl("DiffText", { bg = "#fbdcb2" })
-- linguette (stesso disegno di vscode, colori chiari)
hl("TabLineFill", { bg = c.bar })
hl("TabLine", { fg = "#8a8d91", bg = c.bar })
hl("TabLineSel", { fg = c.fg, bg = c.bg })
hl("VsTabClose", { fg = "#a5a8ab", bg = c.bar })
hl("VsTabCloseSel", { fg = c.grey, bg = c.bg })
hl("VsTabActions", { fg = "#8a8d91", bg = c.bar })

-- sintassi (regole di Breakers)
hl("Comment", { fg = c.grey })
hl("String", { fg = c.green })
hl("Character", { fg = c.pink })
hl("Number", { fg = c.orange })
hl("Float", { fg = c.orange })
hl("Boolean", { fg = c.red })
hl("Constant", { fg = c.pink })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.cyan })
hl("Statement", { fg = c.pink })
hl("Keyword", { fg = c.pink })
hl("Conditional", { fg = c.pink })
hl("Repeat", { fg = c.pink })
hl("Label", { fg = c.pink })
hl("Exception", { fg = c.pink })
hl("Operator", { fg = c.red2 })
hl("PreProc", { fg = c.pink })
hl("Include", { fg = c.pink })
hl("Define", { fg = c.pink })
hl("Macro", { fg = c.blue })
hl("Type", { fg = c.pink })
hl("StorageClass", { fg = c.red })
hl("Structure", { fg = c.pink })
hl("Typedef", { fg = c.red })
hl("Special", { fg = c.cyan })
hl("SpecialChar", { fg = c.pink })
hl("Delimiter", { fg = c.brown })
hl("Tag", { fg = c.red })
hl("Underlined", { fg = c.blue, underline = true })
hl("Todo", { fg = c.orange2, bold = true })
hl("Error", { fg = c.red })

local ts = {
  ["@comment"] = "Comment",
  ["@string"] = { fg = c.green }, ["@string.escape"] = { fg = c.pink },
  ["@character"] = { fg = c.pink }, ["@number"] = { fg = c.orange }, ["@number.float"] = { fg = c.orange },
  ["@boolean"] = { fg = c.red }, ["@constant.builtin"] = { fg = c.red },
  ["@constant"] = { fg = c.pink }, ["@constant.macro"] = { fg = c.pink },
  ["@variable"] = { fg = c.fg }, ["@variable.builtin"] = { fg = c.red },
  ["@variable.parameter"] = { fg = c.fg }, ["@variable.member"] = { fg = c.fg },
  ["@property"] = { fg = c.fg },
  ["@function"] = { fg = c.cyan }, ["@function.call"] = { fg = c.fg },
  ["@function.method"] = { fg = c.cyan }, ["@function.method.call"] = { fg = c.fg },
  ["@function.builtin"] = { fg = c.blue }, ["@function.macro"] = { fg = c.blue },
  ["@constructor"] = { fg = c.blue },
  ["@keyword"] = { fg = c.pink }, ["@keyword.function"] = { fg = c.pink },
  ["@keyword.type"] = { fg = c.pink }, ["@keyword.modifier"] = { fg = c.red },
  ["@keyword.return"] = { fg = c.pink }, ["@keyword.operator"] = { fg = c.pink },
  ["@keyword.import"] = { fg = c.pink }, ["@keyword.directive"] = { fg = c.pink },
  ["@keyword.directive.define"] = { fg = c.pink },
  ["@type"] = { fg = c.type }, ["@type.builtin"] = { fg = c.pink },
  ["@type.definition"] = { fg = c.def }, ["@type.named"] = { fg = c.type }, ["@type.struct"] = { fg = c.def }, ["@module"] = { fg = c.type },
  ["@operator"] = { fg = c.red2 },
  ["@punctuation.delimiter"] = { fg = c.brown }, ["@punctuation.bracket"] = { fg = c.fg },
  ["@punctuation.special"] = { fg = c.cyan },
  ["@tag"] = { fg = c.red }, ["@tag.attribute"] = { fg = c.pink }, ["@tag.delimiter"] = { fg = c.cyan },
  ["@markup.heading"] = { fg = c.fg, bold = true }, ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true }, ["@markup.link"] = { fg = c.blue },
  ["@markup.link.url"] = { fg = c.blue, underline = true }, ["@markup.raw"] = { bg = c.line },
  ["@markup.list"] = { fg = c.orange }, ["@markup.quote"] = { fg = c.grey },
  ["@markup.math"] = { fg = c.orange },
  ["@diff.plus"] = { fg = c.green }, ["@diff.minus"] = { fg = c.red }, ["@diff.delta"] = { fg = c.orange2 },
  ["@lsp.type.macro"] = { fg = c.pink }, ["@lsp.type.parameter"] = { fg = c.fg },
  ["@lsp.type.property"] = { fg = c.fg },
}
for g, v in pairs(ts) do hl(g, type(v) == "string" and { link = v } or v) end

-- LaTeX (vimtex)
hl("texCmd", { fg = c.pink }); hl("texCmdEnv", { fg = c.pink }); hl("texEnvArgName", { fg = c.orange })
hl("texMathZone", { fg = c.cyan }); hl("texMathCmd", { fg = c.blue }); hl("texPartArgTitle", { fg = c.fg, bold = true })

-- diagnostica, git, explorer, telescope
hl("DiagnosticError", { fg = c.red }); hl("DiagnosticWarn", { fg = c.orange2 })
hl("DiagnosticInfo", { fg = c.blue }); hl("DiagnosticHint", { fg = c.cyan })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.orange2 })
hl("Added", { fg = c.green }); hl("Changed", { fg = c.orange }); hl("Removed", { fg = c.red })
hl("NeoTreeNormal", { fg = c.fg, bg = "#f3f4f5" }); hl("NeoTreeNormalNC", { fg = c.fg, bg = "#f3f4f5" })
hl("NeoTreeEndOfBuffer", { fg = "#f3f4f5", bg = "#f3f4f5" })
hl("NeoTreeWinSeparator", { fg = c.sel, bg = "#f3f4f5" })
hl("NeoTreeRootName", { fg = c.fg, bold = true }); hl("NeoTreeDirectoryName", { fg = c.fg })
hl("NeoTreeDirectoryIcon", { fg = c.grey }); hl("NeoTreeExpander", { fg = c.grey })
hl("NeoTreeCursorLine", { bg = c.sel }); hl("NeoTreeDotfile", { fg = c.grey })
hl("NeoTreeGitModified", { fg = c.orange2 }); hl("NeoTreeGitUntracked", { fg = c.green })
hl("NeoTreeTabActive", { fg = c.fg, bg = "#f3f4f5", bold = true })
hl("NeoTreeTabInactive", { fg = c.grey, bg = "#f3f4f5" })
hl("TelescopeNormal", { fg = c.fg, bg = c.bg }); hl("TelescopeBorder", { fg = c.sel, bg = c.bg })
hl("TelescopeSelection", { bg = c.line }); hl("TelescopeMatching", { fg = c.blue, bold = true })
hl("TelescopePromptPrefix", { fg = c.cyan })
hl("WhichKey", { fg = c.cyan }); hl("WhichKeyGroup", { fg = c.pink }); hl("WhichKeyDesc", { fg = c.fg })

-- terminale dentro nvim
local term = { "#333333", c.red, c.green, c.orange2, c.blue, c.pink, c.cyan, "#d5d9dd",
  "#999999", c.red, c.green, c.orange, c.blue, c.pink, c.cyan, "#fcfdfd" }
for i, v in ipairs(term) do vim.g["terminal_color_" .. (i - 1)] = v end
