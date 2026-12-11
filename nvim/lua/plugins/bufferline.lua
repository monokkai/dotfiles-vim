-- bufferline lists BUFFERS, so the scratch buffer nvim creates when the last
-- real buffer closes shows up as a [No Name] entry. nvim always needs one
-- buffer alive, so it cannot simply be deleted -- this filters it out of the
-- bufferline instead.
--
-- (craftzdog never hits this: his tabline renders tab pages, not buffers.)
return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        custom_filter = function(buf)
          -- Hide unnamed, unmodified, empty scratch buffers.
          if vim.api.nvim_buf_get_name(buf) ~= "" then
            return true
          end
          if vim.bo[buf].modified then
            return true
          end
          if vim.bo[buf].buftype ~= "" then
            return true
          end
          local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
          local empty = #lines == 0 or (#lines == 1 and lines[1] == "")
          return not empty
        end,
      },
    },
  },
}
