vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	local repo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({ "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath })
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require("core.lazy")

-- load plugins
require("lazy").setup({
	{
		"NvChad/NvChad",
		lazy = false,
		branch = "v2.5",
		import = "nvchad.plugins",
	},

	{ import = "plugins" },
	{ import = "plugins.dap" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")
-- extra base46 integrations enabled in chadrc (plugins outside NvChad don't load these themselves)
for _, name in ipairs(require("chadrc").base46.integrations or {}) do
	pcall(dofile, vim.g.base46_cache .. name)
end

require("core.options")
require("core.autocmds")
require("core.commands")

vim.schedule(function()
	require("core.mappings")
	require("core.theme")
end)
