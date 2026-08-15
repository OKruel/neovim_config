local setup, conform = pcall(require, "conform")
if not setup then
	vim.notify("conform not found!", vim.log.levels.WARN)
	return
end

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		markdown = { "prettier" },
		vimwiki = { "prettier" },
		bash = { "shfmt" },
	},
	format_on_save = {
		lsp_fallback = true,
		timeout_ms = 500,
	},
})
