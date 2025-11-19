return {
  {
    "ghostty",
    dir = "/Applications/Ghostty.app/Contents/Resources/vim/vimfiles/",
    lazy = false,
  },
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      signs_staged = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
      },
    },
  },
  {
    "smjonas/inc-rename.nvim",
    opts = {},
    keys = {
      {
        "<leader>lr",
        function()
          local inc_rename = require("inc_rename")
          return ":" .. inc_rename.config.cmd_name .. " " .. vim.fn.expand("<cword>")
        end,
        expr = true,
        desc = "rename: inc",
      },
    },
  },
  {
    "chrisgrieser/nvim-early-retirement",
    opts = {
      retirementAgeMins = 10,
      minimumBufferNum = 3,
      notificationOnAutoClose = true,
    },
    event = "VeryLazy",
  },
  {
    "windwp/nvim-ts-autotag",
    lazy = false,
    config = true,
    opts = {
      opts = {
        enable_close_on_slash = true,
      },
    },
  },
  {
    "folke/todo-comments.nvim",
    event = "BufReadPost",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { signs = false },
  },
  {
    {
      "cbochs/grapple.nvim",
      dependencies = {
        { "echasnovski/mini.icons" },
      },
      opts = function()
        MiniIcons.mock_nvim_web_devicons()

        return {
          scope = "git", -- also try out "git_branch"
          quick_select = "aweruio",
        }
      end,
      event = { "BufReadPost", "BufNewFile" },
      cmd = "Grapple",
      keys = {
        { "'", "<cmd>Grapple open_tags<cr>", desc = "Grapple toggle tag" },
        { "<leader>m", "<cmd>Grapple toggle<cr>", desc = "Grapple toggle tag" },
        { "<leader>M", "<cmd>Grapple toggle_tags<cr>", desc = "Grapple open tags window" },
        { "<leader>n", "<cmd>Grapple cycle_tags next<cr>", desc = "Grapple cycle next tag" },
        { "<leader>p", "<cmd>Grapple cycle_tags prev<cr>", desc = "Grapple cycle previous tag" },
      },
    },
  },
  {
    "zbirenbaum/copilot.lua",
    event = "InsertEnter",
    cmd = "Copilot",
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept = "<Tab>",
          accept_word = "<M-Tab>",
          accept_line = false,
        },
      },
    },
    keys = {
      {
        "<M-e>",
        function()
          require("copilot.suggestion").accept()
        end,
      },
      {
        "<M-w>",
        function()
          require("copilot.suggestion").accept_word()
        end,
      },
      {
        "<M-l>",
        function()
          require("copilot.suggestion").accept_line()
        end,
      },
    },
  },
}
