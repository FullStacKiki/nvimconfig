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
return M
