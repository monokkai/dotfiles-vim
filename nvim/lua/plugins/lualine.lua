-- lualine with flat separators.
--
-- LazyVim's default uses the powerline triangles (U+E0B0/E0B2). Setting every
-- separator to "" makes the sections butt up square, matching the flat tmux
-- statusline.
return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.section_separators = { left = "", right = "" }
      opts.options.component_separators = { left = "", right = "" }
      return opts
    end,
  },
}
