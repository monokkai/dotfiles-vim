-- File explorer
require("oil").setup({
	default_file_explorer = true,
	columns = {
		"icon",
		{ "permissions", highlight = "Type" },
		{ "size", highlight = "String" },
		{ "mtime", highlight = "Keyword" },
	},
	keymaps = {
		["h"] = { "actions.parent", mode = "n" },
		["q"] = { "actions.close", mode = "n" },
		-- <CR> opens the entry in a NEW TAB instead of reusing the current
		-- window, so every file picked from the explorer gets its own tab.
		-- Directories must still navigate inside oil, not spawn a tab.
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
		-- keep a way to open in the current window
		["<C-CR>"] = { "actions.select", mode = "n" },
	},
	view_options = {
		show_hidden = true,
	},
	-- Park the cursor on the filename instead of the leftmost column. The
	-- default "editable" lets it sit on the icon/permissions columns, which
	-- makes the block cursor hard to aim at the name you want.
	constrain_cursor = "name",
	float = {
		padding = 8,
		border = "rounded",
		win_options = {
			winblend = 0,
		},
		max_width = 200,
	},
	preview_win = {
		update_on_cursor_moved = true,
	},
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
})

require("copilot").setup({
	suggestion = {
		auto_trigger = true,
		keymap = {
			accept = "<C-l>",
			accept_word = "<M-l>",
			accept_line = "<M-S-l>",
			next = "<M-]>",
			prev = "<M-[>",
			dismiss = "<C-]>",
		},
	},
	filetypes = {
		markdown = true,
		help = true,
	},
})
