-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  -- 用 NvChad 自带的主题选择器（<leader>tc）切换，它会改写下面这行；
  -- 桌面和终端会跟着换（见 lua/core/theme.lua）。"matugen" 表示用 theme.sh 的预设配色。
  theme = "palenight",
  transparency = false,

  -- base46 默认只给 NvChad 自带的插件配色；这些插件要手动开启，才会用上桌面同一套配色
  integrations = {
    "snacks",
    "neogit",
    "diffview",
    "flash",
    "grug_far",
    "render-markdown",
    "dap",
    "notify", -- noice 的通知视图
  },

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
