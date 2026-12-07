-- Catppuccin -- omerxx's theme, darkened.
--
-- Mocha's stock base is #1e1e2e; this drops it (and the mantle/crust steps
-- below it) to a darker ramp while keeping the accent colours untouched.
--
-- NOTE: setup() runs and the colorscheme is applied in `config`, not via `opts`
-- alone. LazyVim applies the colorscheme during its own startup, which can land
-- before the opts merge -- the theme then renders with the stock background.
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = true, -- Ghostty's blurred bg shows through
        color_overrides = {
          mocha = {
            base = "#11111b",   -- was #1e1e2e
            mantle = "#0d0d15", -- was #181825
            crust = "#08080f",  -- was #11111b
          },
        },
        integrations = {
          telescope = true,
          neotree = true,
          treesitter = true,
          native_lsp = { enabled = true },
          mini = true,
          which_key = true,
          harpoon = true,
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin" },
  },
}
