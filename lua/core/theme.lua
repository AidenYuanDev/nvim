-- 让桌面跟着 NvChad 的主题走
-- NvChad 的主题选择器（<leader>tc）确认后会把主题名写进 chadrc.lua。
-- 这里监视 chadrc.lua：主题一变，本 nvim 立即换色，并调用 theme.sh 让桌面和终端从同一主题取色。
-- 开着多个 nvim 时每个都会收到通知，theme.sh 用锁保证只执行一次。
local chadrc = vim.fn.stdpath("config") .. "/lua/chadrc.lua"
local script = vim.fn.expand("~/.config/scripts/theme.sh")

local function theme_in_chadrc()
	for _, line in ipairs(vim.fn.readfile(chadrc)) do
		local name = line:match('^%s*theme%s*=%s*"([^"]+)"')
		if name then
			return name
		end
	end
end

local function sync_desktop(name)
	vim.system({ script, "nvchad:" .. name }, { text = true, env = { THEME_SYNC = "1" } }, function(res)
		if res.code ~= 0 then
			vim.schedule(function()
				vim.notify("桌面配色同步失败：" .. vim.trim(res.stderr or ""), vim.log.levels.ERROR)
			end)
		end
	end)
end

local function on_change()
	local name = theme_in_chadrc()
	if not name then
		return
	end
	local nvconfig = require("nvconfig")
	if nvconfig.base46.theme ~= name then
		require("nvchad.themes.utils").reload_theme(name)
	end
	if name ~= "matugen" then -- "matugen" = 预设配色模式，由 theme.sh 负责
		sync_desktop(name)
	end
end

-- 编辑器保存文件时可能会替换文件（inode 变了），所以每次触发后重新挂监视
local watcher
local function watch()
	if watcher then
		watcher:stop()
	end
	watcher = vim.uv.new_fs_event()
	watcher:start(chadrc, {}, vim.schedule_wrap(function()
		vim.defer_fn(function()
			on_change()
			watch()
		end, 100)
	end))
end
watch()

-- :Lazy update 之后 NvChad 的主题可能改了颜色，重新取一次色
vim.api.nvim_create_autocmd("User", {
	pattern = "LazyUpdate",
	callback = function()
		local name = theme_in_chadrc()
		if name and name ~= "matugen" then
			vim.system({ script, "nvchad:" .. name })
		end
	end,
})
