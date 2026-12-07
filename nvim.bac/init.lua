if vim.loader then
	vim.loader.enable()
end

-- _G.dd = function(...)
--     require("util.debug").dump(...)
-- end
-- vim.print = _G.dd

_G.Monokkai = require("monokkai.utils")
require("monokkai.config.options")
require("monokkai.config.keymaps")
require("monokkai.config.autocmds")
require("monokkai.config.commands")
require("monokkai.config.workarounds")
require("monokkai.plugins")

-- My own bindings, loaded last so they win over any colliding upstream key.
require("monokkai.config.keymaps-monokkai")
