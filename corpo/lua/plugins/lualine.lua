local function kanagawa_lualine()
  local colorscheme = require("kanagawa.colors").setup()
  local palette = colorscheme.palette

  local mode_colors = {
    normal = palette.crystalBlue,
    insert = palette.waveAqua1,
    visual = palette.oniViolet,
    replace = palette.springViolet1,
    command = palette.autumnRed,
  }

  local boldColor = palette.fujiWhite
  local basicColor = palette.oldWhite

  return mode_colors, boldColor, basicColor
end

local function tokyonight_lualine()
  -- local ret = {
  --   bg = "#24283b",
  --   bg_dark = "#1f2335",
  --   bg_dark1 = "#1b1e2d",
  --   bg_highlight = "#292e42",
  --   blue = "#7aa2f7",
  --   blue0 = "#3d59a1",
  --   blue1 = "#2ac3de",
  --   blue2 = "#0db9d7",
  --   blue5 = "#89ddff",
  --   blue6 = "#b4f9f8",
  --   blue7 = "#394b70",
  --   comment = "#565f89",
  --   cyan = "#7dcfff",
  --   dark3 = "#545c7e",
  --   dark5 = "#737aa2",
  --   fg = "#c0caf5",
  --   fg_dark = "#a9b1d6",
  --   fg_gutter = "#3b4261",
  --   green = "#9ece6a",
  --   green1 = "#73daca",
  --   green2 = "#41a6b5",
  --   magenta = "#bb9af7",
  --   magenta2 = "#ff007c",
  --   orange = "#ff9e64",
  --   purple = "#9d7cd8",
  --   red = "#f7768e",
  --   red1 = "#db4b4b",
  --   teal = "#1abc9c",
  --   terminal_black = "#414868",
  --   yellow = "#e0af68",
  --   git = {
  --     add = "#449dab",
  --     change = "#6183bb",
  --     delete = "#914c54",
  --   },
  -- }

  local colors = require("tokyonight.colors").setup()

  local mode_colors = {
    normal = colors.blue,
    insert = colors.green2,
    visual = colors.magenta,
    replace = colors.orange,
    command = colors.red,
  }

  local boldColor = "#ffffff"
  local basicColor = colors.fg

  return mode_colors, boldColor, basicColor
end

local function get_winbar(is_active)
  return {
    lualine_a = {
      { "%=" },
      { -- filetype icon
        "filetype",
        icon_only = true,
        separator = "",
        padding = { left = 1, right = 0 },
      },
      { -- filename centered to middle of window
        "filename",
        file_status = true,
        newfile_status = true,
        color = { fg = Snacks.util.color(is_active and "Special" or "Comment"), gui = "BOLD" },
        padding = { left = 0, right = 0 },
      },
    },
    lualine_b = {
      {
        "diff",
        source = function()
          local gitsigns = vim.b.gitsigns_status_dict
          if gitsigns then
            return {
              added = gitsigns.added,
              modified = gitsigns.changed,
              removed = gitsigns.removed,
            }
          end
        end,
      },
      { "diagnostics" },
    },
    lualine_c = {
      { "%=" },
    },
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  }
end

return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      { "echasnovski/mini.icons" },
    },
    event = "BufRead",
    init = function()
      vim.g.lualine_laststatus = vim.o.laststatus
      if vim.fn.argc(-1) > 0 then
        -- set an empty statusline till lualine loads
        vim.o.statusline = " "
      else
        -- hide the statusline on the starter page
        vim.o.laststatus = 0
      end
    end,
    opts = function()
      MiniIcons.mock_nvim_web_devicons()

      local none = "NONE"

      -- local mode_colors, boldColor, basicColor = kanagawa_lualine()
      local mode_colors, boldColor, basicColor = tokyonight_lualine()

      local theme = {}

      for k, v in pairs(mode_colors) do
        theme[k] = {
          a = { bg = none, fg = v, gui = "bold" },
          b = { bg = none, fg = boldColor, gui = "bold" },
          c = { bg = none, fg = basicColor },
          y = { bg = none, fg = basicColor },
          x = { bg = none, fg = boldColor, gui = "bold" },
          z = { bg = none, fg = v, gui = "bold" },
        }
      end

      local lualine_require = require("lualine_require")
      lualine_require.require = require

      vim.o.laststatus = vim.g.lualine_laststatus

      local git_root = ""

      if vim.g.is_git_repo then
        local toplevel = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
        local toplevel_parts = vim.split(toplevel, "/", { plain = true, trimempty = true })
        git_root = toplevel_parts[#toplevel_parts]
      end

      local opts = {
        options = {
          theme = theme,
          component_separators = "",
          section_separators = "",
          globalstatus = true,
        },
        extensions = { "man", "mason" },
        winbar = get_winbar(true),
        inactive_winbar = get_winbar(false),

        sections = {
          lualine_a = {
            { -- show cwd (project dir nvim.project)
              function()
                local cwd = vim.fn.getcwd()
                local path = vim.fs.basename(cwd)

                if git_root ~= path then
                  path = git_root .. "/" .. path
                end

                return "󱉭 " .. path
              end,
            },
          },
          lualine_b = {
            {
              "branch",
              padding = { left = 0, right = 0 },
            },
          },
          lualine_c = {
            { -- show macro recording
              function()
                local reg = vim.fn.reg_recording()
                if reg == "" then
                  return ""
                end -- not recording
                return " recording to @" .. reg
              end,
              padding = { left = 0, right = 0 },
              color = function()
                return { fg = Snacks.util.color("Constant") }
              end,
            },
          },
          lualine_x = {},
          lualine_y = {
            {
              function()
                return " "
              end,
              color = function()
                local status = require("sidekick.status").get()
                if status then
                  return status.kind == "Error" and "DiagnosticError" or status.busy and "DiagnosticWarn" or "Special"
                end
              end,
              cond = function()
                local status = require("sidekick.status")
                return status.get() ~= nil
              end,
            },
            {
              function()
                local status = require("sidekick.status").cli()
                return " " .. (#status > 1 and #status or "")
              end,
              cond = function()
                return #require("sidekick.status").cli() > 0
              end,
              color = function()
                return "Special"
              end,
            },
          },
          lualine_z = {
            { -- show lazy update status
              require("lazy.status").updates,
              cond = require("lazy.status").has_updates,
              color = function()
                return { fg = Snacks.util.color("Special") }
              end,
            },
          },
        },
      }

      return opts
    end,
  },
}
