-- Telescope: finestra di ricerca con anteprima per file, testo, buffer, file recenti.
-- Tasti in keymaps.lua (Ctrl+P / Cmd+P, Spazio Spazio, Spazio /, Spazio s…).
return {
  { "nvim-telescope/telescope.nvim", branch = "master", cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local actions = require("telescope.actions")
      require("telescope").setup({
        defaults = {
          prompt_prefix = "  ",
          selection_caret = " ",
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top", width = 0.85, height = 0.8, preview_width = 0.55 },
          file_ignore_patterns = { "%.git/", "node_modules/", "target/", "%.DS_Store" },
          mappings = {
            i = { ["<Esc>"] = actions.close, ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous },
          },
        },
        pickers = {
          find_files = { hidden = true },
          buffers = { sort_mru = true, ignore_current_buffer = true },
        },
      })
      pcall(require("telescope").load_extension, "fzf")
    end },
}
