return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = function()
		return {
			-- backend for notifications: noice routes `vim.notify` and renders its
			-- `notify` view through snacks.notifier (see noice.lua)
			notifier = {
				enabled = true,
			},
			-- replaces NvChad's indent-blankline (disabled in nvchad-overrides.lua)
			indent = {
				enabled = true,
				scope = {
					hl = {
						"DiagnosticError", -- red
						"String", -- green
						"Function", -- blue
						"Keyword", -- purple
						"Number", -- orange
					},
				},
			},
		}
	end,
}
