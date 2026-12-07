local icons = Monokkai.icons
local lualine_utils = require("monokkai.utils.lualine")
local lazygit_utils = require("monokkai.utils.lazygit")

-- sonokai (sainnhe/sonokai) -- vimscript theme, configured through globals
-- that must be set BEFORE the colorscheme command.
vim.g.sonokai_style = "default"
vim.g.sonokai_transparent_background = 1 -- let Ghostty's blurred bg show through
vim.g.sonokai_better_performance = 1
vim.g.sonokai_enable_italic = 1
vim.g.sonokai_diagnostic_text_highlight = 0
vim.g.sonokai_diagnostic_line_highlight = 0
vim.g.sonokai_diagnostic_virtual_text = "colored"
vim.g.sonokai_current_word = "bold"
vim.cmd.colorscheme("sonokai")

-- Transparent-background fixups.
--
-- sonokai paints split borders in `black` (#181819) because it assumes its own
-- opaque bg0 behind them. Over a transparent terminal that is near-invisible,
-- so the separators between windows disappear. These re-point the structural
-- lines at the grey ramp and strip the leftover opaque backgrounds.
local function sonokai_transparent_fixups()
	local ok, p = pcall(vim.fn["sonokai#get_palette"], vim.g.sonokai_style or "default", vim.empty_dict())
	if not ok or type(p) ~= "table" then
		return
	end
	local function c(n)
		return p[n] and p[n][1] or nil
	end

	local hl = vim.api.nvim_set_hl

	-- Window / split separators: visible but not loud.
	-- bg4 (#414550) only reaches 1.42:1 against bg0 -- too faint to read as a
	-- line. grey_dim is a clear hairline without turning into a frame.
	hl(0, "WinSeparator", { fg = c("grey_dim"), bg = "NONE" })
	hl(0, "VertSplit", { fg = c("grey_dim"), bg = "NONE" })

	-- Floats: transparent body, grey border, so popups match the terminal.
	hl(0, "NormalFloat", { fg = c("fg"), bg = "NONE" })
	hl(0, "FloatBorder", { fg = c("grey_dim"), bg = "NONE" })
	hl(0, "FloatTitle", { fg = c("yellow"), bg = "NONE", bold = true })

	-- Tabline fill: the strip the slant tabs sit on.
	hl(0, "TabLineFill", { bg = "NONE" })

	-- Gutter / column furniture.
	hl(0, "SignColumn", { bg = "NONE" })
	hl(0, "FoldColumn", { bg = "NONE" })
	hl(0, "LineNr", { fg = c("grey_dim"), bg = "NONE" })
	hl(0, "CursorLineNr", { fg = c("yellow"), bg = "NONE", bold = true })
	hl(0, "EndOfBuffer", { fg = c("bg0"), bg = "NONE" })

	-- Pickers / explorer panes.
	hl(0, "SnacksPickerBorder", { fg = c("grey_dim"), bg = "NONE" })
	hl(0, "SnacksPickerTitle", { fg = c("yellow"), bg = "NONE", bold = true })
end

sonokai_transparent_fixups()

-- Re-apply after any future :colorscheme, which resets every highlight group.
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "sonokai",
	callback = function()
		sonokai_transparent_fixups()
		require("monokkai.utils.tabline").setup()
	end,
	desc = "Re-apply transparent-bg fixups and tabline colours",
})

require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

-- Custom tabline setup
require("monokkai.utils.tabline").setup()
vim.o.showtabline = 1
vim.o.tabline = "%!v:lua.require('monokkai.utils.tabline').render()"

require("snacks").setup({
	indent = { enabled = true },
	scroll = { enabled = false },
	picker = {
		enabled = true,
		sources = {
			files = { hidden = true },
			grep = { hidden = true },
		},
	},
	notifier = { enabled = true },
	statuscolumn = { enabled = true },
	words = { enabled = true },
	lazygit = {
		enabled = true,
		configure = true, -- auto-sets nvim-remote preset & syncs theme
		config = {
			-- Open files selected in lazygit in the pane it was launched from,
			-- instead of the nvim-remote preset's new tab. See utils/lazygit.lua.
			os = {
				edit = lazygit_utils.edit_command(),
				editAtLine = lazygit_utils.edit_command({ at_line = true }),
			},
		},
		theme = {
			activeBorderColor = { fg = "WarningMsg", bold = true },
		},
	},
})

require("tiny-cmdline").setup({
	position = {
		y = "20%",
	},
})

require("lualine").setup({
	options = {
		theme = "auto",
		globalstatus = true,
		disabled_filetypes = { statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" } },
		refresh = {
			events = {
				"WinEnter",
				"BufEnter",
				"BufWritePost",
				"SessionLoadPost",
				"FileChangedShellPost",
				"VimResized",
				"Filetype",
				"CursorMoved",
				"CursorMovedI",
				"ModeChanged",
				-- Macro
				"RecordingEnter",
				"RecordingLeave",
			},
		},
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },

		lualine_c = {
			lualine_utils.root_dir(),
			{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
			{
				lualine_utils.pretty_path({
					length = 0,
					relative = "cwd",
					modified_hl = "MatchParen",
					directory_hl = "",
					filename_hl = "Bold",
					modified_sign = "",
					readonly_icon = " 󰌾 ",
				}),
			},
		},
		lualine_x = {
			lualine_utils.macro_recording(),
			{
				"diagnostics",
				symbols = {
					error = icons.diagnostics.Error,
					warn = icons.diagnostics.Warn,
					info = icons.diagnostics.Info,
					hint = icons.diagnostics.Hint,
				},
			},
			{
				"diff",
				symbols = {
					added = icons.git.added,
					modified = icons.git.modified,
					removed = icons.git.removed,
				},
				source = function()
					local gitsigns = vim.b.gitsigns_status_dict
					if gitsigns then
						return {
							added = gitsigns.added,
							modified = gitsigns.changed,
							removed = gitsigns.removed,
						}
					end
				end,
			},
		},
		lualine_y = {
			{ "progress", separator = " ", padding = { left = 1, right = 1 } },
		},
		lualine_z = {
			{ "location", padding = { left = 1, right = 1 } },
		},
	},
})

require("incline").setup({
	window = {
		margin = { vertical = 0, horizontal = 1 },
		zindex = 10,
	},
	hide = {
		cursorline = "smart",
	},
	render = function(props)
		local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
		if vim.bo[props.buf].modified then
			filename = "[+] " .. filename
		end

		local icon, hl = MiniIcons.get("file", filename)
		return { { icon, group = hl }, { " " }, { filename } }
	end,
})

require("codediff").setup({
	explorer = {
		width = 50,
		auto_open_on_cursor = true,
		view_mode = "tree", -- "list" or "tree"
		line_stats = {
			enabled = true,
		},
	},
	diff = {
		compact = true,
		compact_context_lines = 8,
		compact_sync_folds = true, -- open/close folds in both panes together
	},
	keymaps = {
		view = {},
	},
})

vim.diagnostic.config({
	underline = true,
	update_in_insert = false,
	virtual_text = {
		spacing = 4,
		source = "if_many",
		prefix = "●",
		format = function(diagnostic)
			return string.format("%s (%s: %s)", diagnostic.message, diagnostic.source, diagnostic.code)
		end,
	},
	severity_sort = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
			[vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
			[vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
			[vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
		},
	},
})
