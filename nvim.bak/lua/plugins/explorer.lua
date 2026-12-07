-- File explorer -- oil.nvim, matching craftzdog's feat/late-2026 config.
--
-- `sf` opens oil in a floating window with a preview pane:
--   require("oil").open_float(nil, { preview = {} })
--
-- This replaces the snacks.picker explorer that was here before. His setup uses
-- oil rather than snacks for browsing, so the columns (permissions/size/mtime),
-- the rounded float and the `h` = parent keymap all come from his file verbatim.

return {
	{
		"stevearc/oil.nvim",
		lazy = false,
		priority = 900,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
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
				-- <CR> opens the entry in a NEW TAB instead of reusing the
				-- current window, so every file picked from the explorer gets its
				-- own tab in the bufferline (which runs in mode = "tabs").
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
			-- Park the cursor on the filename instead of the leftmost column.
			-- The default "editable" lets it sit on the icon/permissions columns,
			-- which makes the block cursor hard to aim at the name you want.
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
		},
		keys = {
			{
				"sf",
				function()
					require("oil").open_float(nil, { preview = {} })
				end,
				desc = "Toggle file explorer",
			},
		},
	},
}
