-- percorso del file per il riquadro in alto del tema ember: cartelle abbreviate (t/p/file.typ)
local M = {}
function M.path()
  local name = vim.fn.expand("%:~:.")
  return name == "" and "[senza nome]" or vim.fn.pathshorten(name)
end

-- ===== tema vscode =====
local function icon(name, ft)
  local ok, dev = pcall(require, "nvim-web-devicons")
  if not ok then return "", nil end
  local ic, grp = dev.get_icon(name, vim.fn.fnamemodify(name, ":e"))
  if not ic then ic, grp = dev.get_icon_by_filetype(ft or "", { default = true }) end
  return ic or "", grp
end

-- colore dell'icona sullo sfondo della linguetta (attiva = sfondo editor, altre = sfondo barra)
local function icon_hl(group, sel)
  local name = "VsIcon" .. group .. (sel and "Sel" or "")
  local fg = vim.api.nvim_get_hl(0, { name = group, link = false }).fg
  local bg = vim.api.nvim_get_hl(0, { name = sel and "TabLineSel" or "TabLine", link = false }).bg
  vim.api.nvim_set_hl(0, name, { fg = fg, bg = bg })
  return name
end

-- linguette dei file aperti, come in VS Code: icona, nome, ✕ (● se non salvato); clic per aprire/chiudere
function M.tabline()
  local cur = vim.api.nvim_get_current_buf()
  local out = {}
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[b].buflisted and vim.bo[b].buftype == "" then
      local sel = b == cur
      local full = vim.api.nvim_buf_get_name(b)
      local name = full == "" and "Senza titolo" or vim.fn.fnamemodify(full, ":t")
      local ic, grp = icon(name, vim.bo[b].filetype)
      local base = sel and "%#TabLineSel#" or "%#TabLine#"
      out[#out + 1] = table.concat({
        "%", b, "@v:lua.VsTabClick@", base, "  %#", icon_hl(grp or "TabLine", sel), "#", ic,
        base, " ", name:gsub("%%", "%%%%"), "  %T",
        "%", b, "@v:lua.VsTabClose@", sel and "%#VsTabCloseSel#" or "%#VsTabClose#",
        vim.bo[b].modified and "●" or "✕", " %T", base, " ",
      })
    end
  end
  return table.concat(out) .. "%#TabLineFill#%=%#VsTabActions#%@v:lua.VsTabSplit@ \u{eb56} %T  \u{ea7c}  "
end

function _G.VsTabClick(b) vim.api.nvim_set_current_buf(b) end
function _G.VsTabClose(b) vim.cmd("confirm bdelete " .. b) end
function _G.VsTabSplit() vim.cmd("vsplit") end

-- breadcrumb sotto le linguette: cartelle › icona file
function M.crumbs()
  local rel = vim.fn.expand("%:~:.")
  if rel == "" then return "" end
  local parts = vim.split(rel, "/", { plain = true })
  local file = table.remove(parts)
  local ic, grp = icon(file, vim.bo.filetype)
  local s = "   "
  for _, p in ipairs(parts) do s = s .. p:gsub("%%", "%%%%") .. " %#VsCrumbSep#›%#WinBar# " end
  local hl = "VsCrumb" .. (grp or "Icon")
  vim.api.nvim_set_hl(0, hl, { fg = grp and vim.api.nvim_get_hl(0, { name = grp, link = false }).fg,
    bg = vim.api.nvim_get_hl(0, { name = "WinBar", link = false }).bg })
  return s .. "%#" .. hl .. "#" .. ic .. "%#WinBar# " .. file:gsub("%%", "%%%%")
end

-- ===== tema ash: barra in alto con modo, ramo git, file e (al centro) le schede =====
local MODES = { n = "NORMAL", i = "INSERT", v = "VISUAL", V = "V-LINE", ["\22"] = "V-BLOCK",
  s = "SELECT", S = "S-LINE", R = "REPLACE", c = "COMMAND", t = "TERMINAL", r = "PROMPT", ["!"] = "SHELL" }

-- ramo git letto da .git/HEAD (anche nei worktree, dove .git è un file); aggiornato entrando nel file
local function branch(buf)
  local git = vim.fs.find(".git", { path = vim.fs.dirname(vim.api.nvim_buf_get_name(buf)), upward = true })[1]
  if not git then return "" end
  if vim.fn.isdirectory(git) == 0 then
    local dir = (vim.fn.readfile(git, "", 1)[1] or ""):match("^gitdir: (.+)$")
    if not dir then return "" end
    git = dir:sub(1, 1) == "/" and dir or vim.fs.joinpath(vim.fs.dirname(git), dir)
  end
  local head = git .. "/HEAD"
  if vim.fn.filereadable(head) == 0 then return "" end
  local line = vim.fn.readfile(head, "", 1)[1] or ""
  return line:match("^ref: refs/heads/(.+)$") or line:sub(1, 7)
end
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "BufWritePost", "ColorScheme" }, {
  callback = function(ev)
    if vim.g.colors_name ~= "ash" or vim.bo[ev.buf].buftype ~= "" then return end
    vim.b[ev.buf].ash_branch = vim.api.nvim_buf_get_name(ev.buf) ~= "" and branch(ev.buf) or ""
  end,
})
vim.api.nvim_create_autocmd("ModeChanged", {
  callback = function() if vim.g.colors_name == "ash" then vim.cmd.redrawtabline() end end,
})

function M.ash()
  local esc = function(s) return (s:gsub("%%", "%%%%")) end
  local buf = vim.api.nvim_get_current_buf()
  local mode = vim.fn.mode()
  local out = { "%#AshMode# ", MODES[mode:sub(1, 1)] or mode, " " }
  if vim.b[buf].ash_branch == nil and vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= "" then
    vim.b[buf].ash_branch = branch(buf)
  end
  local git = vim.b[buf].ash_branch
  if git and git ~= "" then vim.list_extend(out, { "%#AshBranch# ", esc(git), " " }) end
  if vim.bo[buf].buftype == "" then
    local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":t")
    vim.list_extend(out, { "%#AshFile# ", esc(name == "" and "[senza nome]" or name), vim.bo[buf].modified and " [+] " or " " })
  end
  out[#out + 1] = "%#AshBar#%="
  local cur = vim.api.nvim_get_current_tabpage()
  local tabs = vim.api.nvim_list_tabpages()
  for i, t in ipairs(#tabs > 1 and tabs or {}) do   -- con una sola scheda il numero non serve
    vim.list_extend(out, { "%", i, "T", t == cur and "%#AshTab# " or "%#AshTabOther# ", i, " " })
  end
  out[#out + 1] = "%T%#AshBar#%="
  return table.concat(out)
end
return M
