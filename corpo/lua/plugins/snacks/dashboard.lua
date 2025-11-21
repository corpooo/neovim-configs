local M = {}

M.opts = {
  dashboard = {
    preset = {
      keys = {
        { icon = " ", key = "r", desc = "Restore Session", section = "session" },
        { icon = " ", key = "f", desc = "Find File", action = require("plugins.snacks.picker").git_files },
        {
          icon = " ",
          key = "R",
          desc = "Recent Files",
          action = function()
            Snacks.picker.recent()
          end,
        },
        { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
      },
    },
  },
}

M.plugin = {
  "folke/snacks.nvim",
  opts = M.opts,
}

return M
