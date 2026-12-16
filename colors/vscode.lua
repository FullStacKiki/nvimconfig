-- vscode: come VS Code col tema Tokyo Night (screenshot 16/12/2026).
-- Menlo (il font di VS Code su Mac) con commenti in corsivo, nessun altro corsivo;
-- linguette dei file in alto, percorso sotto (breadcrumb), barra di stato piatta in basso.
-- Linguette, breadcrumb e guide di indentazione: options.lua / options_bar.lua; barra: plugins/ui.lua.
local base = require("tokyonight.config").options.on_highlights

require("tokyonight").load({
  style = "night",
  styles = { comments = { italic = true }, keywords = { italic = false }, functions = {}, variables = {} },
  on_highlights = function(hl, c)
    if base then base(hl, c) end
    local bar, ui = "#16161e", "#1a1b26"
    hl.String = { fg = c.green }
    hl.CursorLine = { bg = "#1e2030" }
    hl.LineNr = { fg = "#3b4261" }
    hl.CursorLineNr = { fg = "#a9b1d6" }
    hl.Whitespace = { fg = "#292e42" }                  -- guide di indentazione
    hl.NonText = { fg = "#292e42" }
    hl.EndOfBuffer = { fg = ui }
    hl.WinSeparator = { fg = "#101014" }
    hl.Cursor = { fg = ui, bg = "#c0caf5" }
    -- linguette in alto
    hl.TabLineFill = { bg = bar }
    hl.TabLine = { fg = "#565f89", bg = bar }
    hl.TabLineSel = { fg = "#a9b1d6", bg = ui }
    hl.VsTabClose = { fg = "#565f89", bg = bar }
    hl.VsTabCloseSel = { fg = "#a9b1d6", bg = ui }
    hl.VsTabActions = { fg = "#787c99", bg = bar }
    -- breadcrumb sotto le linguette
    hl.WinBar = { fg = "#787c99", bg = ui }
    hl.WinBarNC = { fg = "#565f89", bg = ui }
    hl.VsCrumbSep = { fg = "#3b4261", bg = ui }
    -- barra di stato
    hl.StatusLine = { fg = "#787c99", bg = bar }
    hl.StatusLineNC = { fg = "#565f89", bg = bar }
  end,
})

vim.g.colors_name = "vscode"
