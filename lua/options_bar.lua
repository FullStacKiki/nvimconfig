-- percorso del file per il riquadro in alto del tema ember: cartelle abbreviate (t/p/file.typ)
local M = {}
function M.path()
  local name = vim.fn.expand("%:~:.")
  return name == "" and "[senza nome]" or vim.fn.pathshorten(name)
end
return M
