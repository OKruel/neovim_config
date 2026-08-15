local setup, lualine = pcall(require, "lualine")
if not setup then
  vim.notify("lualine not found!", vim.log.levels.WARN)
  return
end

local ok, lualine_catppuccin = pcall(require, "lualine.themes.catppuccin")

local theme = ok and lualine_catppuccin or "auto"


lualine.setup({
  options = {
    theme = theme,
    section_separators = "",
    component_separators = "|",
    always_divide_middle = true,
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diagnostics" },
    lualine_c = {
      {
        "filename",
        file_status = true,
        path = 1,
        color = { fg = "white" },
      },
      "datetime",
      "searchcount",
    },
    lualine_x = {},
  },
})
