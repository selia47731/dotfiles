local M = {}

function M.setup()
  require("toggleterm").setup({
    direction = "float",
    start_in_insert = true,
    close_on_exit = true,
    persist_size = true,
    float_opts = {
      border = "rounded",
    },
  })

  vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
      local map = vim.keymap.set
      local opts = { buffer = true, silent = true }

      map("t", "<esc>", [[<C-\><C-n>]], opts)
      map("t", "<C-h>", "<Cmd>wincmd h<cr>", opts)
      map("t", "<C-j>", "<Cmd>wincmd j<cr>", opts)
      map("t", "<C-k>", "<Cmd>wincmd k<cr>", opts)
      map("t", "<C-l>", "<Cmd>wincmd l<cr>", opts)
    end,
  })

  vim.keymap.set("n", "<leader>t", "<cmd>ToggleTerm<cr>", {
    desc = "Toggle terminal",
  })
end

return M
