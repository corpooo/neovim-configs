return {
  {
    "williamboman/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
    dependencies = {
      {
        "williamboman/mason.nvim",
        opts = {
          ui = {
            icons = {
              package_installed = "✓",
              package_pending = "➜",
              package_uninstalled = "✗",
            },
          },
        },
        cmd = "Mason",
        keys = { { "<leader>lm", "<cmd>Mason<cr>", desc = "Mason" } },
      },
      {
        "neovim/nvim-lspconfig",
        keys = {
          { "<leader>ll", "<cmd>LspInfo<cr>" },
        },
      },
      {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
          library = {
            -- See the configuration section for more details
            -- Load luvit types when the `vim.uv` word is found
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            -- Or relative, which means they will be resolved from the plugin dir.
            "lazy.nvim",
            -- Only load the lazyvim library when the `Snacks` global is found
            { path = "snacks.nvim", words = { "Snacks", "snacks" } },
            { path = "mini.icons", words = { "MiniIcons" } },
          },
        },
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
    },
  },
  { -- Lint
    "mfussenegger/nvim-lint",
    event = { "BufReadPost" },
    config = function(_, opts)
      local lint = require("lint")
      lint.linters_by_ft = opts.linters_by_ft or {}

      Crp.autocmd({
        group = "lint",
        when = {
          "BufWritePost",
          "BufReadPost",
          "InsertLeave",
          "CursorHold",
          "CursorHoldI",
        },
        run = function()
          lint.try_lint()
        end,
      })
    end,
  },
  { -- Format
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>lf",
        function()
          require("conform").format({ lsp_format = "fallback" })
        end,
        desc = "format: buffer",
        mode = { "n", "v", "x" },
      },
    },
    opts = {
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true }
        local lsp_format_opt
        if disable_filetypes[vim.bo[bufnr].filetype] then
          lsp_format_opt = "never"
        else
          lsp_format_opt = "fallback"
        end
        return {
          timeout_ms = 500,
          lsp_format = lsp_format_opt,
        }
      end,
    },
  },
}
