-- Options are automatically loaded on the VeryLazy event
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- ─── Undo: session-scoped, like VSCode ───────────────────────────────────────
-- LazyVim turns on `undofile`, which writes the undo tree to disk and reloads
-- it next time the file is opened -- so `u` can walk back through edits made
-- weeks ago. Turning it off limits undo to the current session: close nvim and
-- the history is gone, which is how VSCode behaves.
vim.opt.undofile = false
vim.opt.undolevels = 1000 -- plenty within a session

-- ─── Tabs ────────────────────────────────────────────────────────────────────
-- Don't leave an empty [No Name] tab behind when the last buffer in it closes.
vim.opt.showtabline = 1
