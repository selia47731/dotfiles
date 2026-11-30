local M = {}

function M.setup()
  require("mason").setup()

  require("mason-lspconfig").setup({
    automatic_installation = true,
    ensure_installed = {
      "lua_ls",
      "pyright",
      "denols",
      "harper_ls",
      "texlab",
    },
  })
end

return M

