-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Never let an empty [No Name] buffer linger in the bufferline.
--
-- bufferline.nvim lists BUFFERS, so a scratch buffer left behind by a close
-- shows up as a [No Name] entry. (craftzdog never hits this: his tabline
-- renders tab pages, not buffers.) This wipes any unnamed, unmodified, empty
-- buffer that is no longer displayed in a window.
vim.api.nvim_create_autocmd({ "BufHidden", "BufLeave" }, {
  group = vim.api.nvim_create_augroup("wipe_empty_noname", { clear = true }),
  callback = function(ev)
    local buf = ev.buf
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      -- Still on screen somewhere? leave it.
      if #vim.fn.win_findbuf(buf) > 0 then
        return
      end
      local named = vim.api.nvim_buf_get_name(buf) ~= ""
      local modified = vim.bo[buf].modified
      local bt = vim.bo[buf].buftype
      local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
      local empty = #lines == 0 or (#lines == 1 and lines[1] == "")

      if not named and not modified and bt == "" and empty then
        pcall(vim.api.nvim_buf_delete, buf, { force = true })
      end
    end)
  end,
  desc = "Wipe empty [No Name] buffers so they leave the bufferline",
})
