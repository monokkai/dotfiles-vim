-- Turn off paste mode when leaving insert
vim.api.nvim_create_autocmd("InsertLeave", {
	pattern = "*",
	command = "set nopaste",
})

-- Autosave when leaving insert mode
vim.api.nvim_create_autocmd("InsertLeave", {
	pattern = "*",
	callback = function()
		if vim.bo.modified and vim.bo.buftype == "" and vim.fn.expand("%") ~= "" then
			vim.cmd("silent! write")
		end
	end,
})

-- Disable the concealing in some file formats
-- The default conceallevel is 3 in LazyVim
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "json", "jsonc", "markdown" },
	callback = function()
		vim.opt.conceallevel = 0
	end,
})

-- Custom tag/keyword colours live in config/syntax-colors.lua so they survive a
-- theme swap. Re-applied on ColorScheme because loading a theme clears them.
local syntax = require("config.syntax-colors")

vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("custom_syntax_colors", { clear = true }),
	callback = function()
		syntax.apply()
	end,
})
syntax.apply()

-- Imported names, their { } braces, <Foo.Bar /> components and the `default`
-- keyword. An extmark pass rather than theme highlights: these need scoping to
-- import/export statements, which a colorscheme cannot express.
--
-- Gated on the same switch: these extmarks draw at priority 200, above the
-- theme's own highlights, so leaving them on would keep overriding
-- solarized-osaka even with syntax.apply() disabled.
if syntax.enabled then
	require("diegomaajer.import-colors").setup(syntax.colors.bracket, syntax.colors.keyword)
end

-- ── Transparent tab bar ──────────────────────────────────────────────────────
-- bufferline resolves its own highlight groups from the colorscheme after the
-- ColorScheme event, and it treats a bg of "NONE" in its opts table as a colour
-- name to look up rather than "no background" -- so BufferLineFill and
-- BufferLineBackground come back opaque no matter what the spec says. Clearing
-- them directly afterwards is what actually sticks.
local function clear_tabline_bg()
	for _, g in ipairs({
		-- NB: BufferLineFill is NOT in this list -- it is assigned term_bg
		-- below, and clearing it here would overwrite that on every pass.
		"BufferLineBackground",
		"BufferLineTab",
		"BufferLineTabClose",
		-- NB: the *Selected groups are deliberately absent -- those carry the
		-- amber fill of the active tab and must stay opaque.
		-- The Separator groups are handled below, not here: a slant separator
		-- is a filled glyph whose fg paints the wedge, so clearing fg to NONE
		-- makes it fall back to black instead of disappearing.
		"BufferLineDuplicate",
		"BufferLineDuplicateVisible",
		"BufferLineModified",
		"BufferLineModifiedVisible",
		"TabLine",
		"TabLineFill",
	}) do
		local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
		vim.api.nvim_set_hl(0, g, {
			fg = cur.fg,
			bg = "NONE",
			bold = cur.bold,
			italic = cur.italic,
		})
	end

	-- Slant separators are filled glyphs: fg paints the half facing the tab, bg
	-- the half facing the bar. Neither half may be NONE -- NONE means "inherit",
	-- which on a transparent bar resolves to white and shows as a pale triangle
	-- flanking each tab. Both halves are named, using the bar colour for the
	-- outer half so only the slant edge is visible.
	local term_bg = "#000C11"
	vim.api.nvim_set_hl(0, "BufferLineFill", { fg = term_bg, bg = term_bg })
	vim.api.nvim_set_hl(0, "BufferLineSeparator", { fg = term_bg, bg = term_bg })
	vim.api.nvim_set_hl(0, "BufferLineSeparatorVisible", { fg = term_bg, bg = term_bg })
	vim.api.nvim_set_hl(0, "BufferLineSeparatorSelected", { fg = term_bg, bg = "#B8912A" })
	vim.api.nvim_set_hl(0, "BufferLineOffsetSeparator", { fg = term_bg, bg = term_bg })
end

vim.api.nvim_create_autocmd({ "ColorScheme", "BufWinEnter", "VimEnter" }, {
	group = vim.api.nvim_create_augroup("transparent_tabline", { clear = true }),
	callback = function()
		vim.schedule(clear_tabline_bg)
	end,
})

vim.api.nvim_create_autocmd("User", {
	pattern = "LazyLoad",
	group = "transparent_tabline",
	callback = function()
		vim.schedule(clear_tabline_bg)
	end,
})

-- ── Transparent floats and side panels ───────────────────────────────────────
-- solarized-osaka's `transparent = true` only clears Normal/NormalNC; every
-- float, telescope window and neo-tree panel keeps an opaque #001419, which
-- reads as a solid slab over the terminal (and defeats its blur).
--
-- This cannot live in the ColorScheme autocmd alone: telescope and neo-tree are
-- lazy-loaded and define their own highlight groups *after* ColorScheme has
-- fired, overwriting anything cleared earlier. So it also runs on FileType and
-- on lazy.nvim's LazyLoad event.
local function clear_float_backgrounds()
	local groups = {
		-- generic floats / popups
		"NormalFloat",
		"FloatBorder",
		"FloatTitle",
		"Pmenu",
		"PmenuSbar",
		"WinSeparator",
		"SignColumn",
		"EndOfBuffer",
		-- telescope
		"TelescopeNormal",
		"TelescopeBorder",
		"TelescopeTitle",
		"TelescopePromptNormal",
		"TelescopePromptBorder",
		"TelescopePromptTitle",
		"TelescopeResultsNormal",
		"TelescopeResultsBorder",
		"TelescopeResultsTitle",
		"TelescopePreviewNormal",
		"TelescopePreviewBorder",
		"TelescopePreviewTitle",
		-- neo-tree
		"NeoTreeNormal",
		"NeoTreeNormalNC",
		"NeoTreeFloatNormal",
		"NeoTreeFloatBorder",
		"NeoTreeWinSeparator",
		"NeoTreeEndOfBuffer",
		"NeoTreeTitleBar",
		-- which-key, lazy, mason, noice
		"WhichKeyFloat",
		"WhichKeyBorder",
		"LazyNormal",
		"MasonNormal",
		"NoicePopup",
		"NoiceCmdlinePopup",
	}
	for _, g in ipairs(groups) do
		local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
		vim.api.nvim_set_hl(0, g, {
			fg = cur.fg,
			sp = cur.sp,
			bg = "NONE",
			bold = cur.bold,
			italic = cur.italic,
			underline = cur.underline,
		})
	end

end

vim.api.nvim_create_autocmd({ "ColorScheme", "FileType", "BufWinEnter" }, {
	group = vim.api.nvim_create_augroup("transparent_floats", { clear = true }),
	callback = function()
		vim.schedule(clear_float_backgrounds)
	end,
})

vim.api.nvim_create_autocmd("User", {
	pattern = "LazyLoad",
	group = "transparent_floats",
	callback = function()
		vim.schedule(clear_float_backgrounds)
	end,
})

clear_float_backgrounds()
