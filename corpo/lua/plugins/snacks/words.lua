local M = {}

M.plugin = {
  "folke/snacks.nvim",
  keys = {
    {
      "<a-n>",
      function()
        Snacks.words.jump(vim.v.count1, true)
      end,
      desc = "jump: next reference",
    },
    {
      "<a-p>",
      function()
        Snacks.words.jump(-vim.v.count1, true)
      end,
      desc = "jump: prev reference",
    },
  },
}

return M
