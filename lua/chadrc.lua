-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  -- 主题由 matugen 从桌面配色生成到 lua/themes/matugen.lua（入口：~/.config/scripts/theme.sh），
  -- 与 kitty 背景完全一致，所以不需要透明。还没生成过时回退到 catppuccin。
  theme = vim.uv.fs_stat(vim.fn.stdpath("config") .. "/lua/themes/matugen.lua") and "matugen" or "catppuccin",
  transparency = false,

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

-- noice already auto-shows signature help; NvChad's own trigger calls
-- vim.lsp.buf.signature_help() again, which noice treats as "focus the popup"
-- and runs stopinsert
M.lsp = { signature = false }

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
