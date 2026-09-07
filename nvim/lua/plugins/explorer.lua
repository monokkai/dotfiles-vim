-- Split file browser: tree on the left, file preview on the right.
--
-- Replaces the telescope-file-browser dropdown bound to `sf`, which used
-- `previewer = false` and so rendered as one wide panel with no preview.
--
-- snacks.picker's "telescope" preset is the layout wanted here: the list sits
-- in a left window, the preview in a separate right window, with a gap between
-- the two floats. LazyVim already ships snacks, so there is nothing new to
-- install.

return {
	{
		"folke/snacks.nvim",
		opts = {
			picker = {
				enabled = true,
				sources = {
					-- `sf` -> browse from the current buffer's directory
					explorer = {
						-- The telescope preset ships with reverse = true, which
						-- renders the list bottom-up with the prompt underneath.
						-- reverse = false puts the prompt on top and grows the
						-- list downwards.
						layout = { preset = "telescope", preview = true, reverse = false },
						hidden = true,
						ignored = true,
						-- The explorer source defaults to auto_close = false and
						-- jump = { close = false } -- it is built to stay open as a
						-- persistent tree. Both have to be flipped to get the old
						-- file_browser behaviour of closing once a file is chosen.
						auto_close = true,
						jump = { close = true },
						-- snacks binds `h` to explorer_close (collapse the folder
						-- under the cursor). The old telescope-file-browser used
						-- `h` to walk UP a directory, which is the muscle memory
						-- worth keeping -- so `h` becomes explorer_up and the
						-- collapse action moves onto <BS>.
						win = {
							list = {
								keys = {
									["h"] = "explorer_up",
									["<BS>"] = "explorer_close",
								},
							},
						},
					},
					files = {
						layout = { preset = "telescope", reverse = false },
						hidden = true,
					},
					grep = {
						layout = { preset = "telescope", reverse = false },
					},
				},
			},
		},
		keys = {
			{
				"sf",
				function()
					-- start in the directory of the file being edited, matching
					-- the old telescope-file-browser binding
					Snacks.picker.explorer({
						cwd = vim.fn.expand("%:p:h"),
						layout = { preset = "telescope", preview = true, reverse = false },
						auto_close = true,
						jump = { close = true },
					})
				end,
				desc = "File browser (split preview)",
			},
			{
				"sF",
				function()
					Snacks.picker.explorer({
						cwd = vim.fn.getcwd(),
						layout = { preset = "telescope", preview = true, reverse = false },
						auto_close = true,
						jump = { close = true },
					})
				end,
				desc = "File browser at cwd (split preview)",
			},
		},
	},
}
