return {
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      -- list of servers for mason to install
      ensure_installed = {
        "html",
        "cssls",
        "tailwindcss",
        "graphql",
        "eslint",
      },
    },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "prettier",
        "eslint_d",
      },
    },
  },
  {
    "pmizio/typescript-tools.nvim",
    ft = { "typescript", "typescriptreact", "javascriptreact", "javascript" },
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    opts = {},
  },
  { -- Autoformat
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        javascript = { "prettier", stop_after_first = false },
        javascriptreact = { "prettier", stop_after_first = false },
        typescript = { "prettier", stop_after_first = false },
        typescriptreact = { "prettier", stop_after_first = false },
        css = { "prettier", stop_after_first = false },
        html = { "prettier", stop_after_first = false },
        json = { "prettier", stop_after_first = false },
        jsonc = { "prettier", stop_after_first = false },
        graphql = { "prettier", stop_after_first = false },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local linters_by_ft = opts.linters_by_ft or {}

      local preffered_linter = { "eslint" }

      linters_by_ft.javascript = preffered_linter
      linters_by_ft.javascriptreact = preffered_linter
      linters_by_ft.typescript = preffered_linter
      linters_by_ft.typescriptreact = preffered_linter
    end,
  },
}
