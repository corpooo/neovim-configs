local M = {}

M.plugin = {
  "folke/snacks.nvim",
  keys = {
    {
      "<leader>gg",
      function()
        Snacks.lazygit()
      end,
      desc = "lazygit",
    },
  },
}

return M
