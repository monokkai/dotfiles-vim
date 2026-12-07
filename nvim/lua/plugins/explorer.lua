-- oil.nvim -- my centered float explorer, bound to `sf` in config/keymaps.lua.
-- LazyVim does not ship oil, so it is added here.
return {
  {
    "stevearc/oil.nvim",
    lazy = false,
    priority = 900,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      default_file_explorer = false, -- leave netrw/neo-tree alone
      columns = {
        "icon",
        { "permissions", highlight = "Type" },
        { "size", highlight = "String" },
        { "mtime", highlight = "Keyword" },
      },
      keymaps = {
        ["h"] = { "actions.parent", mode = "n" },
        ["q"] = { "actions.close", mode = "n" },
        -- <CR> opens in a NEW TAB; directories still navigate in place.
        ["<CR>"] = {
          desc = "Open in a new tab (directories navigate as usual)",
          callback = function()
            local oil = require("oil")
            local entry = oil.get_cursor_entry()
            if entry and entry.type == "directory" then
              oil.select()
              return
            end
            oil.select({ tab = true })
          end,
          mode = "n",
        },
        ["<C-CR>"] = { "actions.select", mode = "n" },
      },
      view_options = { show_hidden = true },
      -- Park the cursor on the filename, not the icon column.
      constrain_cursor = "name",
      float = {
        padding = 8,
        border = "rounded",
        win_options = { winblend = 0 },
        max_width = 200,
      },
      preview_win = { update_on_cursor_moved = true },
      lsp_file_methods = { enabled = true, timeout_ms = 1000, autosave_changes = true },
    },
  },
}
