local M = {}

-- Constants
local SOLID_LEFT_ARROW = "" -- nf-ple-lower_right_triangle (U+e0ba)
local SOLID_RIGHT_ARROW = "" -- nf-ple-lower_left_triangle (U+e0b8)
local MAX_NAME_LENGTH = 20
local TRUNCATE_TO = 17

---Setup highlight groups for the tabline
---
---Each separator is ONE filled glyph split diagonally: `fg` paints the half
---facing the tab, `bg` the half facing the fill. With a transparent background
---the outer half must be bg = "NONE" so the terminal shows through -- naming a
---colour there draws a visible dark wedge, and leaving fg unset makes the glyph
---inherit a second colour and look two-tone. Both halves are named explicitly.
function M.setup()
	-- NOTE: colors_override must be a vim dict. A bare {} crosses into
	-- vimscript as an empty LIST and get_palette's extend() raises E712.
	local ok, palette =
		pcall(vim.fn["sonokai#get_palette"], vim.g.sonokai_style or "default", vim.empty_dict())
	if not ok or type(palette) ~= "table" then
		vim.notify("tabline: sonokai palette not found", vim.log.levels.WARN)
		return
	end

	-- palette entries are ['#rrggbb', 'cterm']; take the gui value
	local function c(name)
		local entry = palette[name]
		return entry and entry[1] or nil
	end

	local active_bg = c("yellow") -- sonokai #e7c664
	local active_fg = c("black") -- #181819, dark text on the yellow pill
	local inactive_bg = c("bg3") -- #3b3e48, a step up from the editor bg
	-- `grey` (#7f8490) on bg3 measures 2.85:1, under the 4.5:1 readable floor.
	-- `fg` dimmed is still clearly secondary next to the bold yellow pill.
	local inactive_fg = c("fg") -- #e2e2e3

	-- Active tab: yellow pill, dark bold text
	vim.api.nvim_set_hl(0, "TabLineActive", {
		fg = active_fg,
		bg = active_bg,
		bold = true,
	})

	-- Inactive tab: muted grey-blue pill
	vim.api.nvim_set_hl(0, "TabLineInactive", {
		fg = inactive_fg,
		bg = inactive_bg,
	})

	-- Separators: inner half matches the pill, outer half is transparent
	vim.api.nvim_set_hl(0, "TabLineSepActive", {
		fg = active_bg,
		bg = "NONE",
	})

	vim.api.nvim_set_hl(0, "TabLineSepInactive", {
		fg = inactive_bg,
		bg = "NONE",
	})

	-- Fill area (transparent)
	vim.api.nvim_set_hl(0, "TabLineFill", {
		bg = "NONE",
	})
end

---Get file icon using MiniIcons with fallback
---@param filename string
---@return string icon, string hl
local function get_icon(filename)
	if MiniIcons and MiniIcons.get then
		return MiniIcons.get("file", filename)
	end
	return "", "Normal"
end

---Get display name for a buffer
---@param bufnr number
---@return string name, string icon
local function get_buf_info(bufnr)
	local bufname = vim.api.nvim_buf_get_name(bufnr)
	local buftype = vim.bo[bufnr].buftype
	local filetype = vim.bo[bufnr].filetype

	-- Handle special buffer types
	if buftype == "terminal" then
		return "[Terminal]", ""
	end

	if filetype == "oil" then
		local dir = bufname:gsub("^oil://", "")
		dir = vim.fn.fnamemodify(dir, ":~")
		if #dir > MAX_NAME_LENGTH then
			dir = "…" .. dir:sub(-TRUNCATE_TO)
		end
		return dir, ""
	end

	if bufname == "" then
		return "[No Name]", ""
	end

	local filename = vim.fn.fnamemodify(bufname, ":t")
	local icon = get_icon(filename)

	-- Truncate long filenames
	if #filename > MAX_NAME_LENGTH then
		filename = filename:sub(1, TRUNCATE_TO) .. "…"
	end

	return filename, icon
end

---Render a single tab
---@param tabnr number
---@param is_active boolean
---@return string
local function render_tab(tabnr, is_active)
	local buflist = vim.fn.tabpagebuflist(tabnr)
	local winnr = vim.fn.tabpagewinnr(tabnr)
	local bufnr = buflist[winnr]

	if not bufnr then
		return ""
	end

	local filename, icon = get_buf_info(bufnr)
	local modified = vim.bo[bufnr].modified

	-- Build the tab content
	local title = "   " .. icon .. " " .. filename
	if modified then
		title = "   [+] " .. icon .. " " .. filename
	end
	title = title .. "   "

	-- Select highlight groups based on active state
	local tab_hl = is_active and "%#TabLineActive#" or "%#TabLineInactive#"
	local sep_hl = is_active and "%#TabLineSepActive#" or "%#TabLineSepInactive#"

	-- Build clickable tab with separators
	return string.format(
		"%%%dT%s%s%s%s%s%s%%T",
		tabnr,
		sep_hl,
		SOLID_LEFT_ARROW,
		tab_hl,
		title,
		sep_hl,
		SOLID_RIGHT_ARROW
	)
end

---Render the complete tabline
---@return string
function M.render()
	local ok, result = pcall(function()
		local parts = {}
		local current_tab = vim.fn.tabpagenr()
		local tab_count = vim.fn.tabpagenr("$")

		for tabnr = 1, tab_count do
			local is_active = tabnr == current_tab
			parts[#parts + 1] = render_tab(tabnr, is_active)
		end

		return table.concat(parts) .. "%#TabLineFill#"
	end)

	if not ok then
		return "%#TabLineFill#"
	end
	return result
end

return M
