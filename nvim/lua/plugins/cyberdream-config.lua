local M = {}

function M.setup()
  require("cyberdream").setup({
    variant = "auto",
    transparent = true,
    saturation = 1,
    italic_comments = true,
    hide_fillchars = false,
    borderless_pickers = true,
    terminal_colors = true,
    cache = false,

    extensions = {
      dashboard = true,
      lazy = true,
      telescope = true,
      treesitter = true,
      notify = true,
    },
  })
  require("plugins.lualine-config").setup()
end

return M
