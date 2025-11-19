return {
  {
    "mrjones2014/smart-splits.nvim",
    lazy = false,
    keys = function()
      local splits = require("smart-splits")
      return {
        { "<A-S-h>", splits.resize_left },
        { "<A-S-j>", splits.resize_down },
        { "<A-S-k>", splits.resize_up },
        { "<A-S-l>", splits.resize_right },
        { "<C-h>", splits.move_cursor_left },
        { "<C-j>", splits.move_cursor_down },
        { "<C-k>", splits.move_cursor_up },
        { "<C-l>", splits.move_cursor_right },
      }
    end,
  },
}
