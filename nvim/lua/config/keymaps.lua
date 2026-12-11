-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.api.nvim_set_keymap("i", "jj", "<Esc>", { noremap = false })
vim.api.nvim_set_keymap("i", "jk", "<Esc>", { noremap = false })

-- ─────────────────────────────────────────────────────────────────────────────
-- My own keybindings, carried over from my previous config.
-- Everything above this line is omerxx's; everything below is mine.
-- ─────────────────────────────────────────────────────────────────────────────

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Registers: act without clobbering the yank register
keymap.set("n", "x", '"_x')
keymap.set("n", "<Leader>p", '"0p')
keymap.set("n", "<Leader>P", '"0P')
keymap.set("v", "<Leader>p", '"0p')
keymap.set("n", "<Leader>c", '"_c')
keymap.set("n", "<Leader>C", '"_C')
keymap.set("v", "<Leader>c", '"_c')
keymap.set("v", "<Leader>C", '"_C')
keymap.set("n", "<Leader>d", '"_d')
keymap.set("n", "<Leader>D", '"_D')
keymap.set("v", "<Leader>d", '"_d')
keymap.set("v", "<Leader>D", '"_D')

-- Increment / decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Delete a word backwards
keymap.set("n", "dw", 'vb"_d')

-- Select all
keymap.set("n", "<C-a>", "gg<S-v>G")

-- Disable continuations
keymap.set("n", "<Leader>o", "o<Esc>^Da", opts)
keymap.set("n", "<Leader>O", "O<Esc>^Da", opts)

-- Jumplist
keymap.set("n", "<C-m>", "<C-i>", opts)

-- Tabs
keymap.set("n", "te", ":tabedit<CR>")
keymap.set("n", "<tab>", ":tabnext<CR>", opts)
keymap.set("n", "<s-tab>", ":tabprev<CR>", opts)

-- Splits
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)

-- Move between windows
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Resize windows
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")

-- ─── LSP actions on the ; prefix ─────────────────────────────────────────────
-- The kind really is "source.addMissingImports.ts" -- vtsls suffixes its source
-- actions with .ts, so the unsuffixed name matches nothing. Both are listed so
-- this keeps working if the server is swapped for ts_ls.
keymap.set("n", ";w", function()
  vim.lsp.buf.code_action({
    context = {
      only = { "source.addMissingImports.ts", "source.addMissingImports" },
      diagnostics = {},
    },
    apply = true,
  })
end, { desc = "Add all missing imports" })

keymap.set("n", ";W", vim.lsp.buf.code_action, { desc = "Code Action (quick fix menu)" })
keymap.set("v", ";W", vim.lsp.buf.code_action, { desc = "Code Action (selection)" })
keymap.set("n", ";a", vim.lsp.buf.rename, { desc = "Rename symbol" })
keymap.set("n", ";g", vim.lsp.buf.definition, { desc = "Go to definition" })
keymap.set("n", ";v", vim.lsp.buf.hover, { desc = "Hover docs" })

-- Comments
keymap.set("n", ";q", "gcc", { desc = "Comment line", remap = true })
keymap.set("v", ";q", "gc", { desc = "Comment selection", remap = true })

-- Telescope pickers (LazyVim ships telescope by default)
keymap.set("n", ";f", function()
  require("telescope.builtin").find_files({ no_ignore = false, hidden = true })
end, { desc = "Find files" })

keymap.set("n", ";r", function()
  require("telescope.builtin").live_grep({ additional_args = { "--hidden" } })
end, { desc = "Live grep" })

keymap.set("n", ";t", function()
  require("telescope.builtin").help_tags()
end, { desc = "Help tags" })

keymap.set("n", ";;", function()
  require("telescope.builtin").resume()
end, { desc = "Resume picker" })

keymap.set("n", ";e", function()
  require("telescope.builtin").diagnostics()
end, { desc = "Diagnostics" })

keymap.set("n", ";s", function()
  require("telescope.builtin").treesitter()
end, { desc = "Treesitter symbols" })

keymap.set("n", ";c", function()
  require("telescope.builtin").lsp_incoming_calls()
end, { desc = "LSP incoming calls" })

keymap.set("n", "\\\\", function()
  require("telescope.builtin").buffers()
end, { desc = "List buffers" })

-- Explorer
keymap.set("n", "<leader>t", function()
  require("neo-tree.command").execute({ toggle = true, position = "left" })
end, { desc = "Toggle File Explorer (left tree)" })

keymap.set("n", "sf", function()
  require("oil").open_float(nil, { preview = {} })
end, { desc = "Toggle file explorer (centered float)" })

-- Lazygit
keymap.set("n", "lg", function()
  require("snacks").lazygit({
    win = { width = 0.9, height = 0.9, border = "rounded", wo = { winblend = 0 } },
  })
end, { desc = "Open Lazygit" })

-- Diagnostics
keymap.set("n", "<C-j>", function()
  vim.diagnostic.goto_next()
end, opts)

-- Close the current buffer and drop it from the bufferline, keeping the
-- window layout intact. Plain :bd leaves an empty [No Name] behind.
keymap.set("n", "<leader>bd", function()
  require("snacks").bufdelete()
end, { desc = "Delete buffer" })

keymap.set("n", "<leader>bo", function()
  require("snacks").bufdelete.other()
end, { desc = "Delete other buffers" })
