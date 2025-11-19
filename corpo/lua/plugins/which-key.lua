return {
  { -- Useful plugin to show you pending keybinds.
    "folke/which-key.nvim",
    event = "BufReadPre", -- Sets the loading event to 'VimEnter'
    opts = {
      -- delay between pressing a key and opening which-key (milliseconds)
      -- this setting is independent of vim.opt.timeoutlen
      delay = 800,
      preset = "helix",

      -- Document existing key chains
      spec = {
        { "<leader>g", group = "git" },
        { "<leader>l", group = "code" },
        { "<leader>s", group = "search" },
        { "<leader>t", group = "tabs" },
        { "<leader>u", group = "toggle" },
        { "<leader><space>", group = "upper" },
      },
    },
  },
}
