return {
	{
		"craftzdog/solarized-osaka.nvim",
		lazy = false,
		priority = 1000,
		opts = function()
			return {
				-- craftzdog's late-2026 config uses the "vivid" style, which is
				-- the brighter of solarized-osaka's two variants.
				style = "vivid",
				transparent = true,
				sidebars = {
					"qf",
					"vista_kind",
					"terminal",
					"spectre_panel",
					"startuptime",
					"Outline",
				},
			}
		end,
	},
}
