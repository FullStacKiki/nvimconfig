-- Temi: selettore con anteprima (Spazio uc), tema ricordato tra un avvio e l'altro,
-- e kitty allineato al tema (sfondo, colori e — per mrrobot e phosphor — anche il font).
local M = {}
local SAVE = vim.fn.stdpath("state") .. "/colorscheme"
local KITTY = vim.fn.expand("~/.config/kitty/nvim-theme.conf")
local DEFAULT = "tokyonight-storm"
local FAVORITES = { "tokyonight-storm", "tokyonight-night", "tokyonight-moon", "tokyonight-day", "mrrobot", "phosphor", "paper", "void", "dusk", "ember", "goose", "vscode", "sublime", "ash", "ink" }

-- impostazioni extra di kitty per tema: in kitty_themes.lua, riletto ogni volta
local EXTRA_FILE = vim.fn.stdpath("config") .. "/lua/kitty_themes.lua"
local function themes_file()
  local ok, t = pcall(dofile, EXTRA_FILE)
  return ok and t or {}
end
local function kitty_extra(name)
  return themes_file()[name] or {}
end

-- colori della shell (zsh-syntax-highlighting, suggerimenti): file letto da ~/.zshrc
-- prima di ogni prompt, quindi cambiano anche nelle shell già aperte
local ZSH = vim.fn.expand("~/.config/zsh/nvim-theme.zsh")
local function sync_zsh(name)
  local t = themes_file()
  local lines = vim.list_extend({ "# Scritto da nvim (Spazio uc) — tema: " .. name },
    (t[name] and t[name].zsh) or t.default_zsh or {})
  vim.fn.mkdir(vim.fn.fnamemodify(ZSH, ":h"), "p")
  local old = vim.uv.fs_stat(ZSH) and vim.fn.readfile(ZSH) or {}
  if table.concat(old, "\n") ~= table.concat(lines, "\n") then vim.fn.writefile(lines, ZSH) end
end

local function hex(group, key)
  local v = vim.api.nvim_get_hl(0, { name = group, link = false })[key]
  return v and string.format("#%06x", v) or nil
end

-- SketchyBar: tema "editor" (~/.config/sketchybar/themes/editor), stessi colori e font di qui.
-- La barra viene ricaricata solo se quel tema e' attivo.
local BAR = vim.fn.expand("~/.config/sketchybar")
local function sync_bar(name)
  local dir = BAR .. "/themes/editor"
  if not vim.uv.fs_stat(dir) then return end
  local light = vim.o.background == "light"
  local fg = hex("Normal", "fg") or (light and "#333333" or "#d4d4d4")
  local bg = hex("Normal", "bg") or (light and "#ffffff" or "#000000")
  local function first(key, default, ...)
    for _, g in ipairs({ ... }) do
      local v = hex(g, key)
      if v then return v end
    end
    return default
  end
  local font = "MapleMono-NF-Bold"   -- quello di kitty.conf, se il tema non ne ha uno
  for _, l in ipairs(kitty_extra(name)) do font = l:match("^font_family%s+(.+)$") or font end
  local lines = { "# Scritto da nvim (Spazio uc) — tema: " .. name }
  local function put(k, v) lines[#lines + 1] = k .. "=" .. v:gsub("#", "0xff") end
  put("BG", bg)
  put("FG", fg)
  put("KW", first("fg", fg, "PreProc", "Keyword", "Statement"))
  put("STR", first("fg", fg, "String"))
  put("NUM", first("fg", fg, "Number", "Constant"))
  put("TYPE", first("fg", fg, "@type", "Type"))
  put("COMMENT", first("fg", fg, "Comment"))
  put("CHIP", first("bg", fg, "StatusLine", "CursorLine"))
  put("CHIPFG", first("fg", fg, "StatusLine"))
  lines[#lines + 1] = "KFONT='" .. font .. "'"
  local file = dir .. "/palette.sh"
  local old = vim.uv.fs_stat(file) and vim.fn.readfile(file) or {}
  if table.concat(old, "\n") == table.concat(lines, "\n") then return end
  vim.fn.writefile(lines, file)
  local active = vim.uv.fs_stat(BAR .. "/theme") and vim.fn.readfile(BAR .. "/theme")[1]
  if active == "editor" then pcall(vim.system, { "sketchybar", "--reload" }, { detach = true }) end
end
M.sync_bar = sync_bar

local function sync_kitty(name)
  local lines = { "# Scritto da nvim (Spazio uc) — tema: " .. name, "# Non modificare a mano: viene riscritto a ogni cambio tema." }
  local bg, fg = hex("Normal", "bg"), hex("Normal", "fg")
  if bg then lines[#lines + 1] = "background " .. bg end
  if fg then lines[#lines + 1] = "foreground " .. fg end
  vim.list_extend(lines, kitty_extra(name))
  sync_zsh(name)
  sync_bar(name)
  local old = vim.uv.fs_stat(KITTY) and vim.fn.readfile(KITTY) or {}
  if table.concat(old, "\n") == table.concat(lines, "\n") then return end
  vim.fn.writefile(lines, KITTY)
  -- kitty rilegge la config (font compresi) con SIGUSR1
  if vim.env.KITTY_PID then
    vim.uv.kill(tonumber(vim.env.KITTY_PID), "sigusr1")
  else
    vim.system({ "pkill", "-USR1", "-x", "kitty" })
  end
end

-- crt vive solo in Ghostty (il terminale con l'effetto monitor), e Ghostty ha solo crt
local GHOSTTY = vim.env.TERM_PROGRAM == "ghostty"
local CRT = "crt"

local function devicons(color)
  pcall(function() require("nvim-web-devicons").setup({ color_icons = color }) end)
end

function M.apply(name, save)
  if GHOSTTY then name, save = CRT, false end   -- in Ghostty il tema è fisso e non tocca kitty
  if name == CRT and not GHOSTTY then return false end
  local ok = pcall(vim.cmd.colorscheme, name)
  if not ok then return false end
  local pal = require("mono").palettes[name]
  local mono = pal ~= nil
  devicons((not mono and name ~= "ink") or (mono and pal.icons == "color"))
  -- temi retrò: cursore a blocco che lampeggia anche dentro nvim; gli altri temi tornano al normale
  local retro = mono and name ~= "paper" and pal.cursor ~= "normal"
  vim.o.guicursor = retro and "a:block-blinkwait300-blinkon500-blinkoff500"
    or vim.api.nvim_get_option_info2("guicursor", {}).default
  if save then
    vim.fn.writefile({ name }, SAVE)
    sync_kitty(name)
  end
  return true
end

function M.startup()
  -- in Ghostty (il terminale "crt", con bagliore e curvatura) nvim parte sempre col tema crt,
  -- senza toccare il tema salvato né kitty
  if GHOSTTY then M.apply(CRT, false) return end
  local saved = vim.uv.fs_stat(SAVE) and vim.fn.readfile(SAVE)[1] or DEFAULT
  if not M.apply(saved, false) then M.apply(DEFAULT, false) end
  sync_kitty(vim.g.colors_name)
end

function M.list()
  if GHOSTTY then return { CRT } end
  local out, seen = { }, { [CRT] = true }
  for _, n in ipairs(FAVORITES) do out[#out + 1] = n; seen[n] = true end
  for _, n in ipairs(vim.fn.getcompletion("", "color")) do
    if not seen[n] and n ~= "tokyonight" then out[#out + 1] = n; seen[n] = true end
  end
  return out
end

-- finestrella con l'elenco: muovendo il cursore si vede subito il tema,
-- Invio lo tiene (e aggiorna kitty), Esc/q torna a quello di prima
function M.pick()
  if GHOSTTY then
    vim.notify("In Ghostty il tema è sempre crt. Gli altri temi si scelgono in kitty.")
    return
  end
  local names, original = M.list(), vim.g.colors_name
  local buf = vim.api.nvim_create_buf(false, true)
  local lines = {}
  for _, n in ipairs(names) do lines[#lines + 1] = "  " .. n end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  local width = 28
  local height = math.min(#names, vim.o.lines - 6)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor", width = width, height = height, style = "minimal", border = "rounded",
    row = math.floor((vim.o.lines - height) / 2) - 1, col = math.floor((vim.o.columns - width) / 2),
    title = " Tema ", title_pos = "center",
    footer = " Invio tieni · Esc annulla ", footer_pos = "center",
  })
  vim.wo[win].cursorline = true
  for i, n in ipairs(names) do
    if n == original then vim.api.nvim_win_set_cursor(win, { i, 0 }) end
  end
  local done = false
  local function close(keep)
    if done then return end
    done = true
    local choice = names[vim.api.nvim_win_get_cursor(win)[1]]
    pcall(vim.api.nvim_win_close, win, true)
    if keep then M.apply(choice, true) else M.apply(original, false) end
  end
  vim.api.nvim_create_autocmd("CursorMoved", {
    buffer = buf,
    callback = function() M.apply(names[vim.api.nvim_win_get_cursor(win)[1]], false) end,
  })
  vim.api.nvim_create_autocmd("WinLeave", { buffer = buf, once = true, callback = function() close(false) end })
  local o = { buffer = buf, nowait = true }
  vim.keymap.set("n", "<CR>", function() close(true) end, o)
  for _, k in ipairs({ "<Esc>", "q" }) do vim.keymap.set("n", k, function() close(false) end, o) end
end

return M
