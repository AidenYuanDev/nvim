-- :Theme [预设名] —— 在 nvim 里切换整套配色（桌面、终端、nvim 一起换）
-- 实际调用 ~/.config/scripts/theme.sh；预设在 ~/.config/matugen/presets/
local presets_dir = vim.fn.expand("~/.config/matugen/presets")
local script = vim.fn.expand("~/.config/scripts/theme.sh")

local function presets()
	local names = {}
	for _, f in ipairs(vim.fn.globpath(presets_dir, "*.json", false, true)) do
		table.insert(names, vim.fn.fnamemodify(f, ":t:r"))
	end
	table.sort(names)
	return names
end

local function apply(name)
	vim.notify("切换配色：" .. name .. " …")
	vim.system({ script, name }, { text = true }, function(res)
		vim.schedule(function()
			if res.code ~= 0 then
				vim.notify("切换失败：" .. vim.trim(res.stderr or ""), vim.log.levels.ERROR)
				return
			end
			-- 当前这个 nvim 直接重载高亮（不依赖 reload-nvim.sh 的 socket 通知）
			require("base46").load_all_highlights()
			vim.notify("已切换配色：" .. name)
		end)
	end)
end

vim.api.nvim_create_user_command("Theme", function(opts)
	if opts.args ~= "" then
		apply(opts.args)
	else
		vim.ui.select(presets(), { prompt = "选择配色" }, function(choice)
			if choice then
				apply(choice)
			end
		end)
	end
end, {
	nargs = "?",
	complete = function(lead)
		return vim.tbl_filter(function(n)
			return n:find(lead, 1, true) == 1
		end, presets())
	end,
	desc = "切换整套配色（桌面 + 终端 + nvim）",
})
