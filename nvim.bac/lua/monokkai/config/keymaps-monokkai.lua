-- My own keybindings, kept separate from the upstream craftzdog set so his
-- files stay untouched and these are easy to find.
--
-- Loaded last (see init.lua), so anything here wins over a colliding binding
-- in config/keymaps.lua or plugins/keymaps.lua.

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- ─── LSP actions on the ; prefix ──────────────────────────────────────────────
-- VSCode's Cmd+. is a code action; these put it (and its neighbours) on the
-- home row.
--
-- The kind really is "source.addMissingImports.ts" -- vtsls suffixes its source
-- actions with .ts, so asking for the unsuffixed "source.addMissingImports"
-- matches nothing and silently does nothing. Both spellings are listed so this
-- keeps working if the server is swapped for ts_ls.

keymap.set("n", ";w", function()
	vim.lsp.buf.code_action({
		context = {
			only = { "source.addMissingImports.ts", "source.addMissingImports" },
			diagnostics = {},
		},
		apply = true,
	})
end, { desc = "Add all missing imports" })

keymap.set("n", ";W", function()
	vim.lsp.buf.code_action()
end, { desc = "Code Action (quick fix menu)" })

keymap.set("v", ";W", function()
	vim.lsp.buf.code_action()
end, { desc = "Code Action (selection)" })

keymap.set("n", ";a", function()
	vim.lsp.buf.rename()
end, { desc = "Rename symbol" })

keymap.set("n", ";v", function()
	vim.lsp.buf.hover()
end, { desc = "Hover docs" })

-- Go to definition.
-- NOTE: upstream binds ;g to lazygit. This takes it back for definition, and
-- lazygit stays on lg below.
keymap.set("n", ";g", function()
	vim.lsp.buf.definition()
end, { desc = "Go to definition" })

-- Comment line
keymap.set("n", ";q", "gcc", { desc = "Comment line", remap = true })
keymap.set("v", ";q", "gc", { desc = "Comment selection", remap = true })

-- ─── Explorer ─────────────────────────────────────────────────────────────────
-- sf is NOT bound here on purpose: upstream already binds it to the centered
-- oil float with a preview pane, which is exactly what I want. Overriding it
-- would replace that float with a sidebar.
--
-- <leader>t is my own key and has no upstream equivalent: a tree docked on the
-- left, the counterpart to sf's centered float.
keymap.set("n", "<leader>t", function()
	Snacks.explorer({
		layout = { preset = "sidebar", preview = false },
	})
end, { desc = "Toggle File Explorer (left tree)" })

-- ─── Git ──────────────────────────────────────────────────────────────────────
-- Upstream puts lazygit on ;g; I keep it on lg as well.
keymap.set("n", "lg", function()
	require("monokkai.utils.lazygit").open()
end, { desc = "Open Lazygit" })

-- ─── Diagnostics ──────────────────────────────────────────────────────────────
-- NOTE: upstream binds <C-j> in plugins/keymaps.lua; this overrides it.
keymap.set("n", "<C-j>", function()
	vim.diagnostic.goto_next()
end, opts)

-- ─── Commands ─────────────────────────────────────────────────────────────────
-- Upstream calls this :ToggleFormatter; keep my old name working too.
vim.api.nvim_create_user_command("ToggleAutoformat", function()
	vim.cmd("ToggleFormatter")
end, { desc = "Alias for :ToggleFormatter" })
