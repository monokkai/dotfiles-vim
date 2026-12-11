-- solarized-osaka (craftzdog), style "vivid" -- the only colorscheme.
--
-- Fully transparent: the editor AND every panel (lazygit, telescope, neo-tree,
-- oil, snacks, which-key, lazy, mason) are bg=NONE so Ghostty's blurred
-- background shows through all of them instead of a panel painting its own.
--
-- NOTE: setup() runs and the colorscheme is applied in `config`, not via `opts`
-- alone. LazyVim applies the colorscheme during its own startup, which can land
-- before the opts merge -- the theme then renders opaque.
return {
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("solarized-osaka").setup({
        style = "vivid",
        transparent = true,
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
        sidebars = { "qf", "vista_kind", "terminal", "spectre_panel", "startuptime", "Outline" },
      })
      vim.cmd.colorscheme("solarized-osaka")

      -- Make every panel transparent too. The theme's `transparent` option
      -- covers the editor but several plugin groups still carry their own
      -- background, which reads as a lighter rectangle over the blur.
      local function transparent_panels()
        local ok, c = pcall(function()
          return require("solarized-osaka.colors").setup()
        end)
        if not ok then
          return
        end
        local hl = vim.api.nvim_set_hl
        local NONE = "NONE"

        -- Editor surface
        for _, g in ipairs({
          "Normal", "NormalNC", "SignColumn", "FoldColumn", "EndOfBuffer",
          "CursorLineNr", "LineNr", "ColorColumn", "StatusLine", "StatusLineNC",
          "TabLine", "TabLineFill", "WinBar", "WinBarNC",
        }) do
          local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
          hl(0, g, { fg = cur.fg, bg = NONE, bold = cur.bold, italic = cur.italic })
        end

        -- Floats / popups / completion
        for _, g in ipairs({
          "NormalFloat", "FloatBorder", "FloatTitle", "Pmenu", "PmenuSbar",
          "WhichKeyFloat", "WhichKeyNormal", "NotifyBackground",
          "LazyNormal", "MasonNormal", "NoiceCmdlinePopup",
        }) do
          local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
          hl(0, g, { fg = cur.fg, bg = NONE, bold = cur.bold })
        end

        -- File explorers: neo-tree + oil
        for _, g in ipairs({
          "NeoTreeNormal", "NeoTreeNormalNC", "NeoTreeEndOfBuffer",
          "NeoTreeTitleBar", "NeoTreeFloatBorder", "NeoTreeFloatTitle",
          "OilNormal", "OilFloat",
        }) do
          local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
          hl(0, g, { fg = cur.fg, bg = NONE })
        end

        -- Telescope (all panes)
        for _, g in ipairs({
          "TelescopeNormal", "TelescopeBorder", "TelescopeTitle",
          "TelescopePromptNormal", "TelescopePromptBorder", "TelescopePromptTitle",
          "TelescopeResultsNormal", "TelescopeResultsBorder",
          "TelescopePreviewNormal", "TelescopePreviewBorder",
        }) do
          local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
          hl(0, g, { fg = cur.fg, bg = NONE, bold = cur.bold })
        end

        -- Snacks: lazygit, pickers, dashboard, terminal
        for _, g in ipairs({
          "SnacksNormal", "SnacksNormalNC", "SnacksWinBar", "SnacksWinBarNC",
          "SnacksBackdrop", "SnacksDashboardNormal", "SnacksTerminalNormal",
          "SnacksPickerNormal", "SnacksPickerBorder", "SnacksPickerPreview",
          "SnacksPickerPreviewBorder", "SnacksPickerList", "SnacksPickerInput",
        }) do
          local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
          hl(0, g, { fg = cur.fg, bg = NONE, bold = cur.bold })
        end

        -- Borders in the palette's own colours, so nothing reads as sonokai grey
        hl(0, "WinSeparator", { fg = c.base02, bg = NONE })
        hl(0, "VertSplit", { fg = c.base02, bg = NONE })
      end

      transparent_panels()

      -- Re-apply after any future :colorscheme, which resets every group.
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "solarized-osaka",
        callback = transparent_panels,
        desc = "Keep all panels transparent",
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "solarized-osaka" },
  },
}
