-- crt: monitor a fosfori verdi, solo per Ghostty (tavolozza in lua/mono.lua).
-- Il font IBM VGA non ha corsivo (verrebbe inclinato a forza e si legge male):
-- niente corsivi, si distingue con luminosità, grassetto e sottolineato.
require("mono").load("crt")
vim.g.colors_name = "crt"
local p = require("mono").palettes.crt
local function hl(name, spec) vim.api.nvim_set_hl(0, name, spec) end

for name, spec in pairs(vim.api.nvim_get_hl(0, {})) do
  if spec.italic and not spec.link then
    spec.italic = nil
    hl(name, spec)
  end
end

-- commenti più spenti (prima si distinguevano col corsivo), tipi sottolineati invece che inclinati
hl("Comment", { fg = p.g2 })
hl("Type", { fg = p.g4, underline = false })
hl("String", { fg = p.g4 })
hl("Folded", { fg = p.g3, bg = p.bg1 })
hl("NeoTreeDotfile", { fg = p.g2 })
hl("NeoTreeGitModified", { fg = p.white, bold = true })
hl("WhichKeyGroup", { fg = p.g4 })
hl("@variable.builtin", { fg = p.g4, bold = true })
hl("@tag.attribute", { fg = p.g3 })
