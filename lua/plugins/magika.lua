-- Magika fallback filetype detection (github.com/AidenYuanDev/magika.lua).
-- dev = true loads the local checkout in ~/Project/magika.lua when it exists, else the GitHub repo.
return {
	"AidenYuanDev/magika.lua",
	dev = true,
	lazy = false, -- must be loaded before stdin is read for `cmd | nvim`
	build = ":MagikaInstall", -- installs magika with cargo if it is missing
	opts = {},
}
