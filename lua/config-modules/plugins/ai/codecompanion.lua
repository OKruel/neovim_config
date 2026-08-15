local setup, codecompanion = pcall(require, "codecompanion")
if not setup then
	vim.notify("codecompanion not found!", vim.log.levels.WARN)
	return
end

codecompanion.setup({})
