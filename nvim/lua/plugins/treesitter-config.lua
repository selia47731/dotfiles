local M = {}

function M.setup()
  vim.opt.runtimepath:prepend(
      vim.fn.expand("~/.cache/nvim/dpp/repos/github.com/nvim-treesitter/nvim-treesitter_main/runtime")
  )

  local ts = require("nvim-treesitter")

  ts.setup({
    install_dir = vim.fs.joinpath(
      vim.fn.stdpath("data"),
      "treesitter"
    ),
  })

  vim.api.nvim_create_autocmd("FileType", {
    callback = function(event)
      local ft = vim.bo[event.buf].filetype
      local lang = vim.treesitter.language.get_lang(ft)

      if not lang then
        return
      end

      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

      pcall(vim.treesitter.start, event.buf)
    end
  })
end

return M
