-- Magika fallback filetype detection, maintained locally in ~/Project/magika.lua
return {
	"magika.lua",
	dir = "~/Project/magika.lua",
	lazy = false, -- must be loaded before stdin is read for `cmd | nvim`
	opts = {},
}
