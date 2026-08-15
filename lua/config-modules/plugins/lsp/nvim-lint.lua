local setup, lint = pcall(require, "lint")
if not setup then
  vim.notify("nvim-lint not found!", vim.log.levels.WARN)
  return
end

lint.linters_by_ft = {
  markdown = { "markdownlint-cli2" },
  vimwiki = { "markdownlint-cli2" },
  bash = { "shellcheck" },
}

vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
  callback = function()
    lint.try_lint()
  end,
})
