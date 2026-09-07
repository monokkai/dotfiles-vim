-- Custom syntax colours, kept apart from the colorscheme.
--
-- These sit on top of whatever theme is active. Keeping them here rather than
-- in the theme means the theme stays swappable: change `colorscheme` in
-- config/lazy.lua and these still apply.
--
-- Contrast figures are against solarized-osaka's background, #001419.
--
-- ── OFF ──────────────────────────────────────────────────────────────────────
-- Currently DISABLED: solarized-osaka's own tag/keyword colours are in use.
-- Flip `M.enabled` to true to bring these back; nothing else needs changing.

local M = {}

M.enabled = false

M.colors = {
	-- Imported / user components: <Header>, <BasicPage>, <Box>   4.66:1
	component = "#C53836",
	-- < > </ />                                                  5.16:1
	bracket = "#C83A37",
	-- Built-in html elements: div, h2, section, nav              9.76:1
	tag = "#AEC544",
	-- Attribute names: className=, as=, href=                    5.07:1
	attr = "#298AD1",
	-- Literal text between tags                                 13.7:1
	text = "#E8E8E8",
	-- Module keywords: import / from / export / default         11.05:1
	keyword = "#B6D303",
}

function M.apply()
	if not M.enabled then
		return
	end

	local c = M.colors
	local hl = function(group, fg)
		vim.api.nvim_set_hl(0, group, { fg = fg })
	end

	-- < > </ /> brackets
	for _, g in ipairs({
		"@tag.delimiter",
		"@tag.delimiter.tsx",
		"@tag.delimiter.jsx",
		"@tag.delimiter.astro",
		"@tag.delimiter.vue",
		"@tag.delimiter.svelte",
		"@tag.delimiter.html",
	}) do
		hl(g, c.bracket)
	end

	-- Built-in html elements stay green; capitalised components take the red.
	-- Treesitter gives components BOTH captures and applies @tag last, so the
	-- two can be coloured independently.
	for _, g in ipairs({
		"@tag.builtin",
		"@tag.builtin.tsx",
		"@tag.builtin.jsx",
		"@tag.builtin.astro",
	}) do
		hl(g, c.tag)
	end

	for _, g in ipairs({
		"@tag",
		"@tag.tsx",
		"@tag.jsx",
		"@tag.astro",
		"@tag.vue",
		"@tag.svelte",
		"@constructor.tsx",
	}) do
		hl(g, c.component)
	end

	-- Attribute names
	for _, g in ipairs({
		"@tag.attribute",
		"@tag.attribute.tsx",
		"@tag.attribute.jsx",
		"@tag.attribute.astro",
		"@tag.attribute.vue",
		"@tag.attribute.svelte",
	}) do
		hl(g, c.attr)
	end

	-- Literal text between tags
	for _, g in ipairs({ "@text.tsx", "@none.tsx", "@markup.raw.block" }) do
		hl(g, c.text)
	end

	-- import / from / export. `default` is plain @keyword -- recolouring that
	-- would repaint every keyword in the file -- so it is handled by the
	-- extmark pass in diegomaajer/import-colors.lua instead.
	hl("@keyword.import", c.keyword)
end

return M
