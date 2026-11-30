local M = {}

function M.setup()
  local map = vim.keymap.set
  local splits = require("smart-splits")

  map("n", "<C-h>", splits.move_cursor_left, { desc = "Move Left" })
  map("n", "<C-j>", splits.move_cursor_down, { desc = "Move Down" })
  map("n", "<C-k>", splits.move_cursor_up, { desc = "Move Up" })
  map("n", "<C-l>", splits.move_cursor_right, { desc = "Move Right" })

  map("n", "<A-h>", splits.resize_left, { desc = "Resize Left" })
  map("n", "<A-j>", splits.resize_down, { desc = "Resize Down" })
  map("n", "<A-k>", splits.resize_up, { desc = "Resize Up" })
  map("n", "<A-l>", splits.resize_right, { desc = "Resize Right" })
end

return M
