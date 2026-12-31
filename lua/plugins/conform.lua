return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile", "BufWritePre" },
	config = function()
		local conform = require("conform")
		conform.setup({
			formatters_by_ft = {
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },
				less = { "prettier" },
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				graphql = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				cmake = { "cmake_format" },
				go = { "gofumpt", "goimports" },
				python = { "ruff_organize_imports", "ruff_format" },
				lua = { "stylua" },
				bash = { "shfmt" },
				sh = { "shfmt" },
				toml = { "taplo" },
				xml = { "xmlformatter" },
				svg = { "xmlformatter" },
				proto = { "buf" },
				zsh = { "shfmt" },
				cs = { "csharpier" },
				sql = { "sql_formatter" },
				dockerfile = { "dockerfmt" },
				-- not in mason: github.com/integrated-application-development/pasfmt
				pascal = { "pasfmt" },
				-- no real formatter exists for these, only clean up whitespace
				dosini = { "trim_whitespace", "trim_newlines" },
				desktop = { "trim_whitespace", "trim_newlines" },
				-- svelte, prisma: formatted by their LSP (lsp_format = "fallback")
			},

			format_on_save = function(bufnr)
				if vim.g.disable_autoformat then
					return
				end
				return {
					timeout_ms = 500,
					-- cmake: no LSP fallback, or neocmakelsp formats when cmake_format is skipped
					lsp_format = vim.bo[bufnr].filetype == "cmake" and "never" or "fallback",
				}
			end,

			formatters = {
				["clang-format"] = {
					-- a project's .clang-format wins; Chromium only where there is none
					prepend_args = { "--fallback-style=Chromium" },
				},
				["ruff_organize_imports"] = {
					command = "ruff",
					args = { "check", "--select", "I", "--fix", "--stdin-filename", "$FILENAME", "-" },
					stdin = true,
				},
				["ruff_format"] = {
					command = "ruff",
					args = { "format", "--stdin-filename", "$FILENAME", "-" },
					stdin = true,
				},
				["shfmt"] = {
					prepend_args = { "-i", "2", "-ci" },
				},
				["cmake_format"] = {
					-- only in projects with their own cmake-format config
					condition = function(_, ctx)
						return vim.fs.find({
							".cmake-format.yaml",
							".cmake-format.py",
							".cmake-format.json",
							".cmake-format",
							"cmake-format.yaml",
							"cmake-format.py",
							"cmake-format.json",
						}, { path = ctx.dirname, upward = true })[1] ~= nil
					end,
					prepend_args = {
						"--tab-size",
						"2",
					},
				},
			},
		})
	end,
}
