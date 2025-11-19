return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    opts = {},
    init = function()
      local parser_installed = {
        "lua",
        "vim",
        "vimdoc",
        "html",
        "css",
        "styled",
        "jsdoc",
        "javascript",
        "typescript",
        "tsx",
        "markdown",
        "markdown_inline",
        "json",
        "jsonc",
        "json5",
        "yaml",
        "toml",
        "python",
        "rust",
        "go",
        "bash",
        "sql",
        "dockerfile",
        "gitignore",
        "gitcommit",
        "graphql",
      }

      vim.defer_fn(function()
        require("nvim-treesitter").install(parser_installed)
      end, 1000)
      require("nvim-treesitter").update()

      -- auto-start highlights & indentation
      vim.api.nvim_create_autocmd("FileType", {
        desc = "User: enable treesitter highlighting",
        callback = function(ctx)
          -- highlights
          local hasStarted = pcall(vim.treesitter.start) -- errors for filetypes with no parser

          -- indent
          local noIndent = {}
          if hasStarted and not vim.list_contains(noIndent, ctx.match) then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
