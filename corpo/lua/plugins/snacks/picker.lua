local M = {}

function M.git_files()
  local project_files_opts = {
    layout = { preset = "dropdown", min_width = 60, preview = "main", hidden = { "preview" } },
  }

  local picker_name = "files"

  if vim.g.is_git_repo then
    project_files_opts.cwd = vim.uv.cwd()
    project_files_opts.untracked = true
    picker_name = "git_files"
  else
    project_files_opts.hidden = true
  end

  Snacks.picker[picker_name](project_files_opts)
end

M.opts = {
  picker = {
    actions = {
      sidekick_send = function(...)
        return require("sidekick.cli.picker.snacks").send(...)
      end,
    },
    layouts = {
      select = {
        layout = {
          relative = "cursor",
          row = 1,
          title_pos = "left",
        },
      },
      dropdown = {
        layout = {
          height = 0.3,
          min_width = 60,
        },
      },
      sidebar = {
        layout = {
          width = 60,
        },
      },
    },
    win = {
      input = {
        keys = {
          ["<C-_>"] = { "toggle_focus", mode = { "n", "i" } },
          ["<C-f>"] = { "confirm", mode = { "n", "i" } },
          ["<M-_>"] = { "toggle_help_list", mode = { "n", "i" } },
          ["<M-a>"] = {
            "sidekick_send",
            mode = { "n", "i" },
          },
        },
      },
      list = {
        keys = {
          ["<C-f>"] = { "confirm", mode = { "n", "i" } },
          ["<C-_>"] = "toggle_focus",
          ["<M-_>"] = { "toggle_help_list", mode = { "n", "i" } },
        },
      },
      preview = {
        wo = {
          wrap = true,
          breakindent = true,
        },
      },
    },
    sources = {
      explorer = {},
    },
  },
}

--- @param lhs string Keys to trigger the action
--- @param pick fun(pick: snacks.picker) Pick function
--- @param desc string Picker description
local function map(lhs, pick, desc, map_opts)
  map_opts = vim.tbl_deep_extend("force", map_opts or {}, {
    lhs,
    function()
      pick(Snacks.picker)
    end,
    desc = "pick: " .. desc,
  })

  return map_opts
end

M.keys = {
  -- git files with files fallback
  map("<leader>f", M.git_files, "files"),

  -- smart files
  map("<leader>sf", function(pick)
    pick.smart({ layout = { preset = "dropdown" } })
  end, "smart"),

  -- explorer
  map("<C-e>", function(pick)
    pick.explorer()
  end, "explorer"),

  -- buffers
  map("<C-b>", function(pick)
    pick.buffers({
      layout = { preset = "dropdown", hidden = { "preview" } },
      focus = "list",
      win = {
        input = { keys = { ["<C-b>"] = { "close", mode = { "n", "i" } } } },
        list = { keys = { ["<C-b>"] = "close" } },
      },
    })
  end, "buffers"),
  map("<leader>sa", function(pick)
    pick.autocmds()
  end, "autocommands"),
  map("<leader>sb", function(pick)
    pick.lines()
  end, "buffer lines"),
  map("<leader>sb", function(pick)
    pick.lines()
  end, "buffer lines"),
  map("<leader>sB", function(pick)
    pick.grep_buffers()
  end, "grep_buffers"),
  map("<leader>sC", function(pick)
    pick.command_history()
  end, "command history"),
  map("<leader>s:", function(pick)
    pick.commands()
  end, "commands"),
  map("<leader>sh", function(pick)
    pick.help()
  end, "help"),
  map("<leader>sH", function(pick)
    pick.highlights()
  end, "hl groups"),
  map("<leader>sk", function(pick)
    pick.keymaps()
  end, "keymaps"),
  map("<leader>sr", function(pick)
    pick.recent()
  end, "recent files"),
  map("<leader>sR", function(pick)
    pick.resume()
  end, "resume last"),
  map("<leader>st", function(pick)
    pick.grep_word({
      search = vim.fn.input("search: "),
    })
  end, "buffer lines"),
  map("<leader>sc", function(pick)
    pick.grep_word()
  end, "current word", { mode = { "n", "v" } }),
  map("<C-S-s>", function(pick)
    pick.spelling()
  end, "resume last"),
  map("<leader>sn", function(pick)
    pick.notifications()
  end, "notifications"),
  map("<leader>su", function(pick)
    pick.undo()
  end, "undotree"),
}

M.plugin = {
  "folke/snacks.nvim",
  opts = M.opts,
  keys = M.keys,
}

return M
