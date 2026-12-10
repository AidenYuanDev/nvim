require("nvchad.mappings")

-- add yours here

local map = vim.keymap.set

-- ═══════════════════════════════════════════════════
-- Basic
-- ═══════════════════════════════════════════════════
map("n", ";", ":", { desc = "CMD enter command mode" })

map("v", "<Tab>", ">gv", { desc = "Indent right" })
map("v", "<S-Tab>", "<gv", { desc = "Indent left" })
map("n", "<leader>ww", "<cmd>w<CR>", { desc = "File Save" })
map("n", "<leader>q", "<cmd>q!<CR>", { desc = "File Quit all" })
map("i", "jk", "<ESC>", { desc = "Exit terminal insert mode" })
map("t", "jk", "<C-\\><C-n>", { desc = "Exit terminal insert mode" })

-- Window resize
map("n", "<C-A-h>", "<cmd>vertical resize -2<CR>", { desc = "Window decrease width" })
map("n", "<C-A-l>", "<cmd>vertical resize +2<CR>", { desc = "Window increase width" })
map("n", "<C-A-j>", "<cmd>resize -2<CR>", { desc = "Window decrease height" })
map("n", "<C-A-k>", "<cmd>resize +2<CR>", { desc = "Window increase height" })

-- ═══════════════════════════════════════════════════
-- DAP
-- ═══════════════════════════════════════════════════

-- ── Function keys ───────────────────────────────────
map("n", "<F5>", function()
	require("dap").continue()
end, { desc = "Debug continue" })

map("n", "<F6>", function()
	require("dap").pause()
end, { desc = "Debug pause" })

map("n", "<F9>", function()
	require("dap").run_to_cursor()
end, { desc = "Debug run to cursor" })

map("n", "<F10>", function()
	require("dap").step_over()
end, { desc = "Debug step over" })

map("n", "<F11>", function()
	require("dap").step_into()
end, { desc = "Debug step into" })

map("n", "<F12>", function()
	require("dap").step_out()
end, { desc = "Debug step out" })

-- ── Stepping ────────────────────────────────────────
map("n", "<leader>dc", function()
	require("dap").continue()
end, { desc = "Debug continue" })

map("n", "<leader>dn", function()
	require("dap").step_over()
end, { desc = "Debug step over" })

map("n", "<leader>ds", function()
	require("dap").step_into()
end, { desc = "Debug step into" })

map("n", "<leader>do", function()
	require("dap").step_out()
end, { desc = "Debug step out" })

map("n", "<leader>dr", function()
	require("dap").run_to_cursor()
end, { desc = "Debug run to cursor" })

map("n", "<leader>dp", function()
	require("dap").pause()
end, { desc = "Debug pause" })

-- ── Session control ─────────────────────────────────
map("n", "<leader>dt", function()
	require("dap").terminate()
	require("dapui").close()
end, { desc = "Debug terminate" })

map("n", "<leader>dR", function()
	require("dap").restart()
end, { desc = "Debug restart" })

map("n", "<leader>d.", function()
	require("dap").run_last()
end, { desc = "Debug run last" })

map("n", "<leader>dg", function()
	require("dap").goto_()
end, { desc = "Debug goto line" })

-- ── Breakpoints ─────────────────────────────────────
map("n", "<leader>db", function()
	require("dap").toggle_breakpoint()
end, { desc = "Debug toggle breakpoint" })

map("n", "<leader>dB", function()
	require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Debug conditional breakpoint" })

map("n", "<leader>dL", function()
	require("dap").set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
end, { desc = "Debug log point" })

map("n", "<leader>dX", function()
	require("dap").clear_breakpoints()
end, { desc = "Debug clear breakpoints" })

map("n", "<leader>dQ", function()
	require("dap").list_breakpoints()
	vim.cmd("copen")
end, { desc = "Debug list breakpoints (quickfix)" })

map("n", "<leader>dE", function()
	require("dap").set_exception_breakpoints()
end, { desc = "Debug exception breakpoints" })

-- ── Inspect (widgets) ───────────────────────────────
map({ "n", "v" }, "<leader>dh", function()
	require("dap.ui.widgets").hover()
end, { desc = "Debug hover" })

map("n", "<leader>dwf", function()
	local widgets = require("dap.ui.widgets")
	widgets.centered_float(widgets.frames)
end, { desc = "Debug widget frames" })

map("n", "<leader>dws", function()
	local widgets = require("dap.ui.widgets")
	widgets.centered_float(widgets.scopes)
end, { desc = "Debug widget scopes" })

map("n", "<leader>dwt", function()
	local widgets = require("dap.ui.widgets")
	widgets.centered_float(widgets.threads)
end, { desc = "Debug widget threads" })

map("n", "<leader>dwm", function()
	local addr = vim.fn.input("Memory address (hex): 0x")
	if addr and addr ~= "" then
		local widgets = require("dap.ui.widgets")
		widgets.centered_float(widgets.expression("*(void**)0x" .. addr))
	end
end, { desc = "Debug widget memory" })

map("n", "<leader>dwr", function()
	require("dapui").float_element("repl", {
		width = 100,
		height = 30,
		enter = true,
		position = "center",
		title = "REPL",
	})
end, { desc = "Debug window repl" })

map("n", "<leader>dwc", function()
	require("dapui").float_element("console", {
		width = 100,
		height = 25,
		enter = true,
		position = "center",
		title = "Console",
	})
end, { desc = "Debug window console" })

-- ── Stack navigation ────────────────────────────────
map("n", "<leader>df", function()
	require("dap").up()
end, { desc = "Debug frame up" })

map("n", "<leader>dF", function()
	require("dap").down()
end, { desc = "Debug frame down" })

-- ── DAP UI Toggle ───────────────────────────────────
map("n", "<leader>du", function()
	require("dapui").toggle()
end, { desc = "Debug toggle ui" })

map("n", "<leader>dU", function()
	require("dapui").open({ reset = true })
end, { desc = "Debug reset ui" })

-- ═══════════════════════════════════════════════════
-- Flash
-- ═══════════════════════════════════════════════════
map({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, { desc = "Flash jump" })

map({ "n", "x", "o" }, "S", function()
	require("flash").treesitter()
end, { desc = "Flash treesitter" })

map("o", "r", function()
	require("flash").remote()
end, { desc = "Flash remote" })

map({ "o", "x" }, "R", function()
	require("flash").treesitter_search()
end, { desc = "Flash treesitter search" })

map("c", "<c-s>", function()
	require("flash").toggle()
end, { desc = "Flash toggle search" })

-- ═══════════════════════════════════════════════════
-- Noice
-- ═══════════════════════════════════════════════════
map("c", "<S-Enter>", function()
	require("noice").redirect(vim.fn.getcmdline())
end, { desc = "Noice redirect cmdline" })

map({ "i", "n", "s" }, "<c-f>", function()
	if not require("noice.lsp").scroll(4) then
		return "<c-f>"
	end
end, { silent = true, expr = true, desc = "Noice scroll forward" })

map({ "i", "n", "s" }, "<c-b>", function()
	if not require("noice.lsp").scroll(-4) then
		return "<c-b>"
	end
end, { silent = true, expr = true, desc = "Noice scroll backward" })

-- ═══════════════════════════════════════════════════
-- Notifications
-- ═══════════════════════════════════════════════════
-- `:Noice dismiss` clears the notifications rendered by snacks as well
map("n", "<leader>un", function()
	require("noice").cmd("dismiss")
end, { desc = "Notification dismiss all" })

map("n", "<leader>uh", function()
	require("noice").cmd("history")
end, { desc = "Notification history" })

map("n", "<leader>ul", function()
	require("noice").cmd("last")
end, { desc = "Notification last message" })

map("n", "<leader>ua", function()
	require("noice").cmd("all")
end, { desc = "Notification all messages" })

map("n", "<leader>up", function()
	require("noice").cmd("pick")
end, { desc = "Notification picker" })

-- ═══════════════════════════════════════════════════
-- Venv Select
-- ═══════════════════════════════════════════════════
-- keys = { { "<leader>cv", "<cmd>:VenvSelect<cr>", desc = "Select VirtualEnv", ft = "python" } },

-- ═══════════════════════════════════════════════════
-- Countdown
-- ═══════════════════════════════════════════════════
map("n", "<leader>cc", "<cmd>Countdown<CR>", { desc = "Countdown check remaining" })
map("n", "<leader>cs", "<cmd>CountdownStop<CR>", { desc = "Countdown stop" })

-- ═══════════════════════════════════════════════════
-- Theme（NvChad 主题选择器；<leader>th 被翻译占用，所以用 tc）
-- ═══════════════════════════════════════════════════
map("n", "<leader>tc", function()
	require("nvchad.themes").open()
end, { desc = "Theme pick (NvChad picker, desktop follows)" })

-- ═══════════════════════════════════════════════════
-- Comment Translate
-- ═══════════════════════════════════════════════════
map("n", "<leader>th", "<cmd>CommentTranslateHover<CR>", { desc = "Translate hover" })
map("v", "<leader>th", function()
	local bufnr = vim.api.nvim_get_current_buf()
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
	local start_pos = vim.api.nvim_buf_get_mark(bufnr, "<")
	local end_pos = vim.api.nvim_buf_get_mark(bufnr, ">")
	local start_line, start_col = start_pos[1] - 1, start_pos[2]
	local end_line, end_col = end_pos[1] - 1, end_pos[2]
	local end_line_content = vim.api.nvim_buf_get_lines(bufnr, end_line, end_line + 1, false)[1] or ""
	local end_col_excl = end_col >= #end_line_content and #end_line_content or end_col + 1
	local lines = vim.api.nvim_buf_get_text(bufnr, start_line, start_col, end_line, end_col_excl, {})
	local text = table.concat(lines, "\n")
	if not text or text == "" then
		vim.notify("No text selected", vim.log.levels.WARN)
		return
	end
	require("comment-translate.translate").translate(text, nil, nil, function(result)
		if result then
			require("comment-translate.ui").hover.show(result)
		else
			vim.notify("Translation failed", vim.log.levels.ERROR)
		end
	end)
end, { desc = "Translate hover" })
map("n", "<leader>tH", "<cmd>CommentTranslateHoverToggle<CR>", { desc = "Translate hover toggle" })
map({ "n", "v" }, "<leader>tr", "<cmd>CommentTranslateReplace<CR>", { desc = "Translate replace" })
map("n", "<leader>tt", "<cmd>CommentTranslateToggle<CR>", { desc = "Translate toggle immersive" })
map("n", "<leader>tu", "<cmd>CommentTranslateUpdate<CR>", { desc = "Translate update buffer" })

-- ═══════════════════════════════════════════════════
-- Grug Far
-- ═══════════════════════════════════════════════════
map("n", "<leader>sr", function()
	require("grug-far").open()
end, { desc = "Grug-far search replace" })

map("n", "<leader>sw", function()
	require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } })
end, { desc = "Grug-far search word" })

map({ "n", "x" }, "<leader>ss", function()
	local search = vim.fn.getreg("/")
	if search and vim.startswith(search, "\\<") and vim.endswith(search, "\\>") then
		search = "\\b" .. search:sub(3, -3) .. "\\b"
	elseif search and vim.startswith(search, "\\V") then
		search = search:sub(3)
	end
	local inst = require("grug-far").open({ prefills = { search = search } })
	inst:when_ready(function()
		inst:goto_input("replacement")
	end)
end, { desc = "Grug-far search from @/" })

map({ "n", "x" }, "<leader>si", function()
	require("grug-far").open({ visualSelectionUsage = "auto-detect" })
end, { desc = "Grug-far search in range" })

-- ═══════════════════════════════════════════════════
-- Claude Code
-- ═══════════════════════════════════════════════════
map("n", "<leader>ac", "<cmd>ClaudeCode<cr>", { desc = "Claude toggle" })
map("n", "<leader>af", "<cmd>ClaudeCodeFocus<cr>", { desc = "Claude focus" })
map("n", "<leader>ar", "<cmd>ClaudeCode --resume<cr>", { desc = "Claude resume" })
map("n", "<leader>aC", "<cmd>ClaudeCode --continue<cr>", { desc = "Claude continue" })
map("n", "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", { desc = "Claude select model" })
map("n", "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", { desc = "Claude add buffer" })
map("v", "<leader>as", "<cmd>ClaudeCodeSend<cr>", { desc = "Claude send selection" })
map("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Claude accept diff" })
map("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Claude deny diff" })

-- ═══════════════════════════════════════════════════
-- Git
-- ═══════════════════════════════════════════════════

-- NvChad's telescope git mappings are redundant now that neogit covers both.
pcall(vim.keymap.del, "n", "<leader>cm")
pcall(vim.keymap.del, "n", "<leader>gt")

-- ── Neogit: operations ──────────────────────────────
map("n", "<leader>gg", "<cmd>Neogit<CR>", { desc = "Git status (neogit)" })

-- ── Gitsigns: blame ─────────────────────────────────
map("n", "<leader>gi", function()
	require("gitsigns").toggle_current_line_blame()
end, { desc = "Git blame inline toggle" })

-- ── Diffview: history and diff ──────────────────────
map("n", "<leader>gf", "<cmd>DiffviewFileHistory %<CR>", { desc = "Git history current file" })
map("n", "<leader>gl", "<cmd>.DiffviewFileHistory<CR>", { desc = "Git history current line" })
map("x", "<leader>gl", ":DiffviewFileHistory<CR>", { desc = "Git history selected lines" })
map("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Git diff working tree" })
map("n", "<leader>gq", "<cmd>DiffviewClose<CR>", { desc = "Git diffview close" })

-- Jump from the line under the cursor to the commit that last changed it.
map("n", "<leader>gh", function()
	local file = vim.fn.expand("%:p")
	if file == "" then
		vim.notify("Buffer has no file", vim.log.levels.WARN)
		return
	end
	local line = vim.api.nvim_win_get_cursor(0)[1]
	local out = vim.fn.systemlist({
		"git",
		"-C",
		vim.fn.expand("%:p:h"),
		"blame",
		"-L",
		line .. "," .. line,
		"--porcelain",
		"--",
		file,
	})
	if vim.v.shell_error ~= 0 or not out[1] then
		vim.notify("git blame failed", vim.log.levels.ERROR)
		return
	end
	local hash = out[1]:match("^(%x+)")
	if not hash or hash:match("^0+$") then
		vim.notify("Line is not committed yet", vim.log.levels.WARN)
		return
	end
	vim.cmd("DiffviewOpen " .. hash .. "^!")
end, { desc = "Git show commit of current line" })

-- ═══════════════════════════════════════════════════
-- LeetCode
-- ═══════════════════════════════════════════════════

-- ── Session ─────────────────────────────────────────
map("n", "<leader>le", "<cmd>Leet<CR>", { desc = "Leet enter" })
map("n", "<leader>lq", "<cmd>Leet exit<CR>", { desc = "Leet exit" })

-- ── Problems ────────────────────────────────────────
map("n", "<leader>ll", "<cmd>Leet list<CR>", { desc = "Leet problem list" })
map("n", "<leader>ld", "<cmd>Leet daily<CR>", { desc = "Leet daily question" })
map("n", "<leader>lR", "<cmd>Leet random<CR>", { desc = "Leet random question" })
map("n", "<leader>lT", "<cmd>Leet tabs<CR>", { desc = "Leet opened question tabs" })

-- ── Solving ─────────────────────────────────────────
map("n", "<leader>lt", "<cmd>Leet run<CR>", { desc = "Leet run testcases" })
map("n", "<leader>ls", "<cmd>Leet submit<CR>", { desc = "Leet submit" })
map("n", "<leader>lc", "<cmd>Leet console<CR>", { desc = "Leet console" })
map("n", "<leader>lS", "<cmd>Leet last_submit<CR>", { desc = "Leet load last submission" })
map("n", "<leader>lr", "<cmd>Leet reset<CR>", { desc = "Leet reset code to default" })

-- ── Description ─────────────────────────────────────
map("n", "<leader>lD", "<cmd>Leet desc toggle<CR>", { desc = "Leet toggle description" })
map("n", "<leader>lf", "<cmd>Leet fold<CR>", { desc = "Leet fold description" })
map("n", "<leader>li", "<cmd>Leet info<CR>", { desc = "Leet question info" })
map("n", "<leader>lh", "<cmd>Leet hints<CR>", { desc = "Leet hints" })
map("n", "<leader>lo", "<cmd>Leet open<CR>", { desc = "Leet open in browser" })
map("n", "<leader>ly", "<cmd>Leet yank<CR>", { desc = "Leet yank code" })

-- ── Config ──────────────────────────────────────────
map("n", "<leader>lL", "<cmd>Leet lang<CR>", { desc = "Leet change language" })
map("n", "<leader>lu", "<cmd>Leet cache update<CR>", { desc = "Leet update cache" })
