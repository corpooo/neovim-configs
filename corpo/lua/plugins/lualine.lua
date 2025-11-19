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

      local colors = require("kanagawa.colors").setup()
      local palette = colors.palette
      local none = "NONE"

      local theme = {
        normal = {
          a = { bg = none, fg = palette.carpYellow, gui = "bold" },
          b = { bg = none, fg = palette.fujiWhite, gui = "bold" },
          c = { bg = none, fg = palette.oldWhite },
          y = { bg = none, fg = palette.oldWhite },
          x = { bg = none, fg = palette.fujiWhite },
          z = { bg = none, fg = palette.oldWhite },
        },
        insert = {
          a = { fg = palette.autumnGreen, bg = none, gui = "bold" },
          b = { bg = none, fg = palette.fujiWhite, gui = "bold" },
          c = { bg = none, fg = palette.oldWhite },
          y = { bg = none, fg = palette.oldWhite },
          x = { bg = none, fg = palette.fujiWhite },
          z = { bg = none, fg = palette.oldWhite },
        },
        visual = {
          a = { fg = palette.oniViolet, bg = none, gui = "bold" },
          b = { bg = none, fg = palette.fujiWhite, gui = "bold" },
          c = { bg = none, fg = palette.oldWhite },
          y = { bg = none, fg = palette.oldWhite },
          x = { bg = none, fg = palette.fujiWhite },
          z = { bg = none, fg = palette.oldWhite },
        },
        replace = {
          a = { fg = palette.springViolet1, bg = none, gui = "bold" },
          b = { bg = none, fg = palette.fujiWhite, gui = "bold" },
          c = { bg = none, fg = palette.oldWhite },
          y = { bg = none, fg = palette.oldWhite },
          x = { bg = none, fg = palette.fujiWhite },
          z = { bg = none, fg = palette.oldWhite },
        },
        command = {
          a = { fg = palette.autumnRed, bg = none, gui = "bold" },
          b = { bg = none, fg = palette.fujiWhite, gui = "bold" },
          c = { bg = none, fg = palette.oldWhite },
          y = { bg = none, fg = palette.oldWhite },
          x = { bg = none, fg = palette.fujiWhite },
          z = { bg = none, fg = palette.oldWhite },
        },
        inactive = {
          a = { bg = none, fg = palette.roninYellow, gui = "bold" },
          b = { bg = none, fg = palette.fujiWhite },
          c = { bg = none, fg = palette.oldWhite },
          y = { bg = none, fg = palette.oldWhite },
          x = { bg = none, fg = palette.fujiWhite },
          z = { bg = none, fg = palette.oldWhite },
        },
      }

      local lualine_require = require("lualine_require")
      lualine_require.require = require

      local component_widths = {}

      -- check width of current component and add to maps
      local function add_width(str, name)
        if not str or str == "" then
          component_widths[name] = 0
          return str
        end
        component_widths[name] = vim.api.nvim_eval_statusline(str, {}).width

        return str
      end

      -- fill space bweteen left-most components and middle of terminal
      local function fill_space()
        local used_space = 0
        for _, width in pairs(component_widths) do
          used_space = used_space + width
        end

        local filetype_w = component_widths["filetype"] or 0
        local filename_w = component_widths["filename"] or 0

        used_space = used_space - (filename_w + filetype_w)

        -- Get the ID of the current window (0 refers to the active window)
        local current_win_id = vim.api.nvim_get_current_win()

        local term_width = vim.api.nvim_win_get_width(current_win_id)

        local fill = string.rep(" ", math.floor((term_width - filename_w - filetype_w) / 2) - used_space)
        -- dd(component_widths)
        -- dd(term_width, filename_w, filetype_w, used_space)
        return fill
      end

      vim.o.laststatus = vim.g.lualine_laststatus

      local git_root = ""

      if vim.g.is_git_repo then
        local toplevel = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
        local toplevel_parts = vim.split(toplevel, "/", { plain = true, trimempty = true })
        git_root = toplevel_parts[#toplevel_parts]
      end

      local tmux_wins = vim.fn.systemlist("tmux list-windows -F ' #I:#W#{?window_flags, #F, } '")

      local tmux_windows = {
        { "%=" },
      }

      for _, win in ipairs(tmux_wins) do
        local lualine_win = {
          function()
            return win
          end,
          color = function()
            return { fg = Snacks.util.color("Comment") }
          end,
          separator = "",
        }

        if win:find("*", 1, true) then
          lualine_win.color = function()
            return { fg = Snacks.util.color("Special") }
          end
        end

        table.insert(tmux_windows, lualine_win)
      end

      print("tmux_windows", vim.inspect(tmux_windows))

      local opts = {
        options = {
          theme = theme,
          component_separators = {},
          section_separators = {},
        },
        extesions = { "man", "mason" },
        tabline = {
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
              color = { fg = Snacks.util.color("Special") },
            },
          },
          lualine_b = {
            "branch",
          },
          lualine_c = tmux_windows,
          lualine_x = {},
          lualine_y = { "lsp_status" },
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
        sections = {
          lualine_a = {},
          lualine_b = {
            { -- show diagnostic info
              "diagnostics",
              fmt = function(str)
                return add_width(str, "diagnostics")
              end,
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
              fmt = function(str)
                return add_width(str, "recording")
              end,
            },
            { -- fill space to center filename
              function()
                return fill_space()
              end,
              padding = { left = 0, right = 0 },
            },
            { -- filetype icon
              "filetype",
              icon_only = true,
              separator = "",
              padding = { left = 0, right = 0 },
              fmt = function(str)
                return add_width(str, "filetype")
              end,
            },
            { -- filename centered to middle of window
              "filename",
              file_status = true,
              newfile_status = true,
              path = 1,
              color = { fg = Snacks.util.color("Special"), gui = "BOLD" },
              padding = { left = 0, right = 0 },
              fmt = function(str)
                return add_width(str, "filename")
              end,
            },
          },
          lualine_x = {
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
          },
          lualine_y = {},
          lualine_z = {},
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {
            -- "diff",
            -- "diagnostics",
          },
          lualine_c = {
            { "%=" },
            { -- filetype icon
              "filetype",
              icon_only = true,
              separator = "",
              color = { fg = Snacks.util.color("Comment") },
              padding = { left = 0, right = 0 },
            },
            { -- filename centered to middle of window
              "filename",
              file_status = true,
              newfile_status = true,
              color = { fg = Snacks.util.color("Comment") },
              path = 1,
              padding = { left = 0, right = 0 },
            },
          },
          lualine_x = {},
          lualine_y = {},
          lualine_z = {},
        },
      }

      return opts
    end,
  },
}
