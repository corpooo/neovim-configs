return {
  {
    "echasnovski/mini.icons",
    event = { "UIEnter" },
    version = "*",
    opts = {},
  },
  {
    "echasnovski/mini.move",
    event = { "BufReadPost" },
    version = "*",
    opts = {},
  },
  {
    "echasnovski/mini.surround",
    event = { "BufReadPost" },
    version = "*",
    opts = {},
  },
  {
    "echasnovski/mini.pairs",
    event = { "InsertEnter" },
    version = "*",
    opts = {},
  },
  {
    "echasnovski/mini.comment",
    event = { "BufReadPost" },
    dependencies = {
      {
        "JoosepAlviste/nvim-ts-context-commentstring",
        config = function()
          require("ts_context_commentstring").setup({
            enable_autocmd = false,
          })
        end,
      },
    },
    version = "*",
    opts = {
      options = {
        custom_commentstring = function()
          return require("ts_context_commentstring").calculate_commentstring() or vim.bo.commentstring
        end,
        ignore_blank_lines = true,
      },
    },
  },
  {
    "echasnovski/mini.extra",
    event = "BufReadPost",
    version = "*",
  },
  {
    "echasnovski/mini.ai",
    dependecies = { "echasnovski/mini.extra" },
    event = { "BufReadPost" },
    version = "*",
    opts = function()
      local gen_ai_spec = require("mini.extra").gen_ai_spec

      return {
        n_lines = 500,
        custom_textobjects = {
          B = gen_ai_spec.buffer(),
          D = gen_ai_spec.diagnostic(),
          I = gen_ai_spec.indent(),
          L = gen_ai_spec.line(),
          N = gen_ai_spec.number(),
        },
      }
    end,
  },
  {
    "echasnovski/mini.bracketed",
    event = { "BufReadPost" },
    version = "*",
    opts = {
      window = { suffix = "" },
    },
  },
  { -- Collection of various small independent plugins/modules
    "echasnovski/mini.files",
    opts = {
      mappings = {
        close = "q",
        go_in = "<CR>",
        go_in_plus = "l",
        go_out = "H",
        go_out_plus = "h",
        reset = "<BS>",
        reveal_cwd = "@",
        synchronize = "s",
        trim_left = "<",
        trim_right = ">",
      },
      options = {
        permanent_delete = false,
        use_as_default_explorer = false,
      },
      windows = {
        preview = true,
        width_focus = 30,
        width_preview = 80,
      },
    },
    keys = {
      {
        "<leader>e",
        function()
          local buf_name = vim.api.nvim_buf_get_name(0)
          local dir_name = vim.fn.fnamemodify(buf_name, ":p:h")
          if vim.fn.filereadable(buf_name) == 1 then
            -- Pass the full file path to highlight the file
            require("mini.files").open(buf_name, true)
          elseif vim.fn.isdirectory(dir_name) == 1 then
            -- If the directory exists but the file doesn't, open the directory
            require("mini.files").open(dir_name, true)
          else
            -- If neither exists, fallback to the current working directory
            require("mini.files").open(vim.uv.cwd(), true)
          end
        end,
        desc = "mini: files",
      },
      {
        "<leader>E",
        function()
          require("mini.files").open(vim.uv.cwd(), true)
        end,
        desc = "mini: files (root)",
      },
    },
    config = function(_, opts)
      require("mini.files").setup(opts)
      vim.api.nvim_create_autocmd("User", {
        pattern = "MiniFilesActionRename",
        callback = function(event)
          Snacks.rename.on_rename_file(event.data.from, event.data.to)
        end,
      })
    end,
  },
  {
    "echasnovski/mini.hipatterns",
    recommended = true,
    desc = "Highlight colors in your code. Also includes Tailwind CSS support.",
    event = "BufReadPost",
    opts = function()
      local hi = require("mini.hipatterns")
      return {
        highlighters = {
          hex_color = hi.gen_highlighter.hex_color({ priority = 2000 }),
          shorthand = {
            pattern = "()#%x%x%x()%f[^%x%w]",
            group = function(_, _, data)
              ---@type string
              local match = data.full_match
              local r, g, b = match:sub(2, 2), match:sub(3, 3), match:sub(4, 4)
              local hex_color = "#" .. r .. r .. g .. g .. b .. b

              return MiniHipatterns.compute_hex_color_group(hex_color, "bg")
            end,
            extmark_opts = { priority = 2000 },
          },
          hex_base16 = {
            -- 0xffe1e3e4
            pattern = "()0x%x%x%x%x%x%x%x%x()%f[^%x%w]",
            group = function(_, _, data)
              local match = data.full_match
              local r, g, b = match:sub(5, 6), match:sub(7, 8), match:sub(9, 10)
              local hex_color = "#" .. r .. g .. b

              return MiniHipatterns.compute_hex_color_group(hex_color, "bg")
            end,
          },
        },
      }
    end,
    config = function(_, opts)
      require("mini.hipatterns").setup(opts)
    end,
  },
}
