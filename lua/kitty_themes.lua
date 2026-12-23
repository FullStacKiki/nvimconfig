-- Impostazioni extra di kitty per tema (oltre a sfondo e testo, presi dal tema stesso).
-- theme.lua rilegge questo file a ogni cambio tema: le modifiche valgono anche
-- nei nvim già aperti, senza riavviarli.
local T = {
  mrrobot = {
    -- font dei PC IBM in modalità testo/DOS (BigBlue Terminal, versione Plus con accenti e icone).
    -- Altri provati: "3270NFM-SemCond" (25 pt), "PressStart2P-Regular" (15 pt), "HeavyDataNF" (20 pt)
    "font_family      BigBlueTermPlusNFM",
    -- nel font DOS la ~ è un trattino in alto (˜): la prendo dal 3270, dove sta a metà riga
    "symbol_map U+007E 3270 Nerd Font Mono",
    "bold_font        auto",
    "italic_font      auto",
    "bold_italic_font auto",
    "font_size        18.0",
    "modify_font cell_width 100%",   -- il font è già stretto: lettere attaccate
    "modify_font cell_height 100%",  -- il font è già senza interlinea; sotto il 100% la _ (in fondo alla cella) viene tagliata
    -- cursore a blocco lampeggiante, come un vecchio terminale
    "cursor_shape block",
    "cursor_blink_interval 0.5",
    "cursor_stop_blinking_after 0",
    "cursor #ffffff", "cursor_text_color #000000",
    "selection_background #e6e6e6", "selection_foreground #000000",
    "color0 #000000", "color8 #5c5c5c", "color1 #b3b3b3", "color9 #ffffff",
    "color2 #e6e6e6", "color10 #ffffff", "color3 #b3b3b3", "color11 #ffffff",
    "color4 #8a8a8a", "color12 #ffffff", "color5 #b3b3b3", "color13 #ffffff",
    "color6 #8a8a8a", "color14 #ffffff", "color7 #e6e6e6", "color15 #ffffff",
  },
  phosphor = {
    -- Spleen 8x16: lettere quadrate come nello screenshot di riferimento, ma con più pixel
    -- (ha accenti e grassetto finto di kitty). A 18 pt i pixel sono un filo meno netti che a 16/24:
    -- nitido solo a multipli di 8 (8 = minuscolo, 24 = grande).
    -- Prima: "Pixel4x7-Regular" (ricostruito dallo screenshot, glifi in ~/.config/nvim/fonts) a 14 pt.
    "font_family      Spleen8x16",
    "bold_font        auto",
    "italic_font      Spleen8x16",
    "bold_italic_font auto",
    "font_size        18.0",
    "modify_font cell_width 100%",
    "modify_font cell_height 100%",
    "text_composition_strategy legacy",   -- niente ammorbidimento: pixel pieni
    "cursor_shape block",
    "cursor_blink_interval 0.5",
    "cursor_stop_blinking_after 0",
    "cursor #88ff88", "cursor_text_color #000000",
    "selection_background #1a3a1a", "selection_foreground #ccffa9",
    "color0 #000000", "color8 #446644", "color1 #b87457", "color9 #ff5f5f",
    "color2 #88ff88", "color10 #aaff66", "color3 #aaff66", "color11 #ccffa9",
    "color4 #88aaff", "color12 #6688bb", "color5 #9988dd", "color13 #9988dd",
    "color6 #66cccc", "color14 #aacccc", "color7 #ccffa9", "color15 #ffffff",
  },
  paper = {
    -- Comic Shanns Mono (alternativa gratuita a Comic Code, che è a pagamento). Prima: JetBrainsMonoNL Nerd Font Mono a 14
    "font_family      ComicShannsMono Nerd Font Mono",
    "bold_font        auto",
    "italic_font      auto",
    "bold_italic_font auto",
    "font_size        16.5",
    "modify_font cell_width 100%",
    "modify_font cell_height 115%",   -- interlinea ~1.15
    "disable_ligatures always",
    "text_composition_strategy platform",
    "cursor_shape beam",
    "cursor_blink_interval 0",
    "cursor #1E1E1E", "cursor_text_color #F4F3EF",
    "selection_background #DDDAD2", "selection_foreground none",
    "color0 #1E1E1E", "color8 #8A8A8A", "color1 #3A3A3A", "color9 #1E1E1E",
    "color2 #3A3A3A", "color10 #1E1E1E", "color3 #555555", "color11 #3A3A3A",
    "color4 #3A3A3A", "color12 #1E1E1E", "color5 #555555", "color13 #3A3A3A",
    "color6 #555555", "color14 #3A3A3A", "color7 #DDDAD2", "color15 #F4F3EF",
  },
  void = {
    -- SF Mono (copiato da Terminal.app in ~/Library/Fonts), nero puro come lo screenshot
    "font_family      SF Mono",
    "bold_font        auto",
    "italic_font      auto",
    "bold_italic_font auto",
    "font_size        15.0",
    "modify_font cell_width 100%",
    "modify_font cell_height 110%",
    "disable_ligatures always",
    "text_composition_strategy platform",
    "cursor_shape block",
    "cursor_blink_interval 0",
    "cursor #f2f2f2", "cursor_text_color #000000",
    "selection_background #262626", "selection_foreground none",
    "color0 #000000", "color8 #5f5f5f", "color1 #d9736b", "color9 #d9736b",
    "color2 #b5b5b5", "color10 #f2f2f2", "color3 #e5a03a", "color11 #e5a03a",
    "color4 #8fa3c8", "color12 #8fa3c8", "color5 #a99bd0", "color13 #a99bd0",
    "color6 #8fa3c8", "color14 #a99bd0", "color7 #d4d4d4", "color15 #f2f2f2",
    -- shell: comandi bianchi, argomenti grigi, solo gli errori colorati
    zsh = {
      "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5f5f5f'",
      "ZSH_HIGHLIGHT_STYLES[command]='fg=#f2f2f2'",
      "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#f2f2f2'",
      "ZSH_HIGHLIGHT_STYLES[alias]='fg=#f2f2f2'",
      "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#f2f2f2'",
      "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#d9736b'",
      "ZSH_HIGHLIGHT_STYLES[path]='fg=#d4d4d4,underline'",
      "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#b5b5b5'",
      "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#b5b5b5'",
      "ZSH_HIGHLIGHT_STYLES[comment]='fg=#5f5f5f'",
    },
  },
  crt = {
    -- crt si usa solo in Ghostty (font, colori ed effetto monitor in ~/.config/ghostty):
    -- qui restano solo i colori della shell, copiati in ~/.config/zsh/crt.zsh
    zsh = {
      "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5fa04a'",
      "ZSH_HIGHLIGHT_STYLES[command]='fg=#e0ffc8,bold'",
      "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#e0ffc8,bold'",
      "ZSH_HIGHLIGHT_STYLES[alias]='fg=#e0ffc8,bold'",
      "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#e0ffc8,bold'",
      "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#0a160a,bg=#b4f08c'",
      "ZSH_HIGHLIGHT_STYLES[path]='fg=#b4f08c,underline'",
      "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#9ee07a'",
      "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#9ee07a'",
      "ZSH_HIGHLIGHT_STYLES[comment]='fg=#5fa04a'",
    },
  },
  dusk = {
    -- SF Mono, il font monospace di macOS; fondo blu scuro un po' trasparente
    "font_family      SF Mono",
    "bold_font        auto",
    "italic_font      auto",
    "bold_italic_font auto",
    "font_size        16.0",
    "modify_font cell_width 94%",    -- lettere un po' più vicine
    "modify_font cell_height 110%",
    "disable_ligatures always",
    "text_composition_strategy platform",
    "background_opacity 0.88",       -- fondo leggermente trasparente
    "background_blur 24",            -- con sfocatura dietro, così il testo resta leggibile
    "cursor_shape beam",
    "cursor_blink_interval 0",
    "cursor #eef1f6", "cursor_text_color #1f2633",
    "selection_background #36425a", "selection_foreground none",
    "color0 #252d3b", "color8 #6b7689", "color1 #e06c6c", "color9 #e06c6c",
    "color2 #a3bfa6", "color10 #a3bfa6", "color3 #e8925a", "color11 #e0b07a",
    "color4 #6fa8dc", "color12 #6fa8dc", "color5 #e0b07a", "color13 #e0b07a",
    "color6 #6fa8dc", "color14 #8fbde6", "color7 #d5dae3", "color15 #eef1f6",
    zsh = {
      "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6b7689'",
      "ZSH_HIGHLIGHT_STYLES[command]='fg=#e8925a'",
      "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#e8925a'",
      "ZSH_HIGHLIGHT_STYLES[alias]='fg=#e8925a'",
      "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#e8925a'",
      "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e06c6c'",
      "ZSH_HIGHLIGHT_STYLES[path]='fg=#6fa8dc,underline'",
      "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#a3bfa6'",
      "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#a3bfa6'",
      "ZSH_HIGHLIGHT_STYLES[comment]='fg=#6b7689'",
    },
  },
  ember = {
    -- Menlo, il monospace classico di macOS (stessa famiglia di DejaVu Sans Mono)
    "font_family      Menlo",
    "bold_font        auto",
    "italic_font      auto",
    "bold_italic_font auto",
    "font_size        17.0",
    "modify_font cell_width 100%",
    "modify_font cell_height 100%",
    "disable_ligatures always",
    "text_composition_strategy platform",
    "cursor_shape block",
    "cursor_blink_interval 0",
    "cursor #efede6", "cursor_text_color #000000",
    "selection_background #2e2e2e", "selection_foreground none",
    "color0 #000000", "color8 #707070", "color1 #ec8797", "color9 #ec8797",
    "color2 #b6d17f", "color10 #b6d17f", "color3 #86d1ae", "color11 #86d1ae",
    "color4 #cbd994", "color12 #efede6", "color5 #eb9cc2", "color13 #eb9cc2",
    "color6 #b4b2ab", "color14 #efede6", "color7 #d6d4cc", "color15 #efede6",
    zsh = {
      "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#707070'",
      "ZSH_HIGHLIGHT_STYLES[command]='fg=#ec8797'",
      "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#ec8797'",
      "ZSH_HIGHLIGHT_STYLES[alias]='fg=#ec8797'",
      "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#ec8797'",
      "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f0605a,underline'",
      "ZSH_HIGHLIGHT_STYLES[path]='fg=#d6d4cc,underline'",
      "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#86d1ae'",
      "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#86d1ae'",
      "ZSH_HIGHLIGHT_STYLES[comment]='fg=#9a9a9a'",
    },
  },
  goose = {
    -- stesso font della barra SketchyBar; fondo blu notte un po' trasparente come le sue pillole
    "font_family      JetBrainsMono Nerd Font Mono",
    "bold_font        auto",
    "italic_font      auto",
    "bold_italic_font auto",
    "font_size        16.0",
    "modify_font cell_width 100%",
    "modify_font cell_height 110%",
    "disable_ligatures always",
    "text_composition_strategy platform",
    "background_opacity 0.9",
    "background_blur 24",
    "cursor_shape beam",
    "cursor_blink_interval 0",
    "cursor #ffffff", "cursor_text_color #1c2433",
    "selection_background #36425a", "selection_foreground none",
    "color0 #222b3b", "color8 #6c7890", "color1 #f5a9c6", "color9 #f5a9c6",
    "color2 #a8e6bd", "color10 #a8e6bd", "color3 #f5e0a0", "color11 #ffc59e",
    "color4 #8ec9ff", "color12 #8ec9ff", "color5 #c7b0ff", "color13 #c7b0ff",
    "color6 #8ec9ff", "color14 #a8e6bd", "color7 #e6e6e6", "color15 #ffffff",
    zsh = {
      "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7890'",
      "ZSH_HIGHLIGHT_STYLES[command]='fg=#8ec9ff,bold'",
      "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#c7b0ff,bold'",
      "ZSH_HIGHLIGHT_STYLES[alias]='fg=#f5a9c6,bold'",
      "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#8ec9ff,bold'",
      "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f5a9c6,underline'",
      "ZSH_HIGHLIGHT_STYLES[path]='fg=#e6e6e6,underline'",
      "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#a8e6bd'",
      "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#a8e6bd'",
      "ZSH_HIGHLIGHT_STYLES[comment]='fg=#6c7890'",
    },
  },
  -- colori della shell per tutti gli altri temi (quelli di prima, Tokyo Night)
  default_zsh = {
    "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#565f89'",
    "ZSH_HIGHLIGHT_STYLES[command]='fg=#7aa2f7'",
    "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#bb9af7'",
    "ZSH_HIGHLIGHT_STYLES[alias]='fg=#7dcfff'",
    "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#7aa2f7'",
    "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f7768e'",
    "ZSH_HIGHLIGHT_STYLES[path]='fg=#c0caf5,underline'",
    "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#9ece6a'",
    "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#9ece6a'",
    "ZSH_HIGHLIGHT_STYLES[comment]='fg=#565f89'",
  },
}

-- vscode: Menlo come VS Code su Mac, righe ariose
T.vscode = {
  "font_family      Menlo",
  "bold_font        auto",
  "italic_font      auto",
  "bold_italic_font auto",
  "font_size        16.0",
  "modify_font cell_width 100%",
  "modify_font cell_height 130%",
  "disable_ligatures always",
  "text_composition_strategy platform",
  "cursor #c0caf5", "cursor_text_color #1a1b26",
  "selection_background #283457", "selection_foreground none",
}

-- sublime: editor chiaro su macOS (fondo bianco, cremisi/indaco/blu), Menlo
T.sublime = {
  "font_family      Menlo",
  "bold_font        auto",
  "italic_font      auto",
  "bold_italic_font auto",
  "font_size        16.0",
  "modify_font cell_width 100%",
  "modify_font cell_height 125%",
  "disable_ligatures always",
  "text_composition_strategy 2.4 40",   -- testo più spesso, come nell'immagine di riferimento
  "background_opacity 1.0",
  "cursor #333333", "cursor_text_color #ffffff",
  "selection_background #d8dcdf", "selection_foreground none",
  "color0 #333333", "color8 #969696", "color1 #e3003a", "color9 #e3003a",
  "color2 #2b7a3b", "color10 #3a9a4d", "color3 #b06a00", "color11 #c76b00",
  "color4 #0050f0", "color12 #0050f0", "color5 #7c00f5", "color13 #7c00f5",
  "color6 #3f9a9a", "color14 #5fb4b4", "color7 #8a8d91", "color15 #333333",
  zsh = {
    "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#b3b6b9'",
    "ZSH_HIGHLIGHT_STYLES[command]='fg=#e3003a'",
    "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#7c00f5'",
    "ZSH_HIGHLIGHT_STYLES[alias]='fg=#0050f0'",
    "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#e3003a'",
    "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ec5f66'",
    "ZSH_HIGHLIGHT_STYLES[path]='fg=#333333,underline'",
    "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#1a0fae'",
    "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#1a0fae'",
    "ZSH_HIGHLIGHT_STYLES[comment]='fg=#999999'",
  },
}

-- ash: grigio scuro quasi senza colore, Iosevka SemiBold (stretto, con le legature: -> diventa una freccia)
T.ash = {
  "font_family      IosevkaNFM-SemiBold",
  "bold_font        auto",
  "italic_font      auto",
  "bold_italic_font auto",
  "font_size        17.5",
  "modify_font cell_width 100%",
  "modify_font cell_height 100%",
  "disable_ligatures never",
  "text_composition_strategy platform",
  "background_opacity 1.0",
  "cursor #d4d4d4", "cursor_text_color #222222",
  "selection_background #3d4144", "selection_foreground none",
  "color0 #222222", "color8 #757375", "color1 #d98e84", "color9 #d98e84",
  "color2 #dcdcdc", "color10 #eeeeee", "color3 #e6e4b0", "color11 #e6e4b0",
  "color4 #aaa7ab", "color12 #c4c1c5", "color5 #a4988c", "color13 #bdb1a5",
  "color6 #a19f9c", "color14 #bab8b5", "color7 #dcdcdc", "color15 #eeeeee",
  zsh = {
    "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#757375'",
    "ZSH_HIGHLIGHT_STYLES[command]='fg=#eeeeee'",
    "ZSH_HIGHLIGHT_STYLES[builtin]='fg=#eeeeee'",
    "ZSH_HIGHLIGHT_STYLES[alias]='fg=#e6e4b0'",
    "ZSH_HIGHLIGHT_STYLES[arg0]='fg=#eeeeee'",
    "ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#d98e84'",
    "ZSH_HIGHLIGHT_STYLES[path]='fg=#aaa7ab,underline'",
    "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#a4988c'",
    "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#a4988c'",
    "ZSH_HIGHLIGHT_STYLES[comment]='fg=#757375'",
  },
}

-- ink: solo nero su bianco, font Fairfax HD (quello dello screenshot), margine largo.
-- "FairfaxInk" in ~/Library/Fonts è Fairfax HD più un grassetto, che l'originale non ha
T.ink = {
  "font_family      FairfaxInk-Regular",
  "bold_font        FairfaxInk-Bold",
  "italic_font      auto",
  "bold_italic_font auto",
  "font_size        20.0",
  "modify_font cell_width 100%",
  "modify_font cell_height 104%",
  "disable_ligatures always",
  "text_composition_strategy platform",
  "background_opacity 1.0",
  "window_padding_width 20",
  "cursor #000000", "cursor_text_color #ffffff", "cursor_shape block", "cursor_blink_interval 0",
  "selection_background #000000", "selection_foreground #ffffff",
  "color0 #000000", "color8 #555555", "color1 #000000", "color9 #000000",
  "color2 #000000", "color10 #000000", "color3 #000000", "color11 #000000",
  "color4 #000000", "color12 #000000", "color5 #000000", "color13 #000000",
  "color6 #000000", "color14 #000000", "color7 #555555", "color15 #000000",
  zsh = {
    "ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#999999'",
    "ZSH_HIGHLIGHT_STYLES[command]='none'",
    "ZSH_HIGHLIGHT_STYLES[builtin]='none'",
    "ZSH_HIGHLIGHT_STYLES[alias]='none'",
    "ZSH_HIGHLIGHT_STYLES[arg0]='none'",
    "ZSH_HIGHLIGHT_STYLES[unknown-token]='underline'",
    "ZSH_HIGHLIGHT_STYLES[path]='underline'",
    "ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='none'",
    "ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='none'",
    "ZSH_HIGHLIGHT_STYLES[comment]='none'",
  },
}

-- Tokyo Night (tutte e quattro le varianti): font più piccolo e lineare del Maple Mono di kitty.conf
local tokyo = {
  "font_family      JetBrainsMono Nerd Font Mono",
  "bold_font        auto",
  "italic_font      auto",
  "bold_italic_font auto",
  "font_size        19.0",
  "modify_font cell_width 100%",
  "modify_font cell_height 108%",
  "disable_ligatures always",
}
for _, v in ipairs({ "tokyonight-storm", "tokyonight-night", "tokyonight-moon", "tokyonight-day" }) do
  T[v] = tokyo
end

return T
