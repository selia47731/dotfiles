local M = {}

function M.setup()
  vim.cmd [[
    hi notifyBackground guibg=#000000
  ]]

  require("noice").setup({
    auto_close = true,
    lsp = {
      enabled = true,
      progress = { enabled = true },
      hover = { enabled = true },
      signature = { enabled = true },
      message = { enabled = true, view = "notify" },
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
      },
    },
    presets = {
      bottom_search = true,
      command_palette = true,
      long_message_to_split = true,
      inc_rename = false,
      lsp_doc_border = true,
    },
  })
end

return M
