return {
  "folke/snacks.nvim",
  opts = {
    words = { enabled = true },
  },
  keys = {
    {
      "<a-n>",
      function()
        Snacks.words.jump(vim.v.count1, true)
      end,
      desc = "Next Reference",
    },
    {
      "<a-p>",
      function()
        Snacks.words.jump(-vim.v.count1, true)
      end,
      desc = "Prev Reference",
    },
  },
}
