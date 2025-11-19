local git_smart_picker = function()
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

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      layout = { preset = "top" },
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
  },
  keys = {
    {
      "<leader>f",
      git_smart_picker,
      desc = "find: files",
    },
    {
      "<leader>sf",
      function()
        Snacks.picker.smart({
          layout = { preset = "dropdown", preview = "main" },
        })
      end,
      desc = "find: files (smart)",
    },
    {
      "<C-/>",
      function()
        Snacks.picker.explorer()
      end,
      desc = "find: explorer",
    },
    {
      "<C-b>",
      function()
        ---@diagnostic disable-next-line: missing-fields
        Snacks.picker.buffers({
          layout = {
            preset = "dropdown",
            hidden = { "preview" },
          },
          focus = "list",
          win = {
            input = {
              keys = {
                ["<C-b>"] = { "close", mode = { "n", "i" } },
              },
            },
            list = {
              keys = {
                ["<C-b>"] = "close",
              },
            },
          },
        })
      end,
      desc = "find: buffers",
    },
    {
      "<leader>sa",
      function()
        Snacks.picker.autocmds()
      end,
      desc = "find: autocmds",
    },
    {
      "<leader>sb",
      function()
        Snacks.picker.lines()
      end,
      desc = "find: buffer lines",
    },
    {
      "<leader>sB",
      function()
        Snacks.picker.grep_buffers()
      end,
      desc = "find: grep buffers",
    },
    {
      "<leader>sC",
      function()
        Snacks.picker.command_history()
      end,
      desc = "find: cmd history",
    },
    {
      "<leader>s:",
      function()
        Snacks.picker.commands()
      end,
      desc = "find: commands",
    },
    {
      "<leader>sd",
      function()
        ---@diagnostic disable-next-line: undefined-field
        Snacks.picker.diagnostics_buffer()
      end,
      desc = "diagnostics: document",
    },
    {
      "<leader>sD",
      function()
        Snacks.picker.diagnostics()
      end,
      desc = "diagnostics: workspace",
    },
    {
      "<leader>sh",
      function()
        Snacks.picker.help({
          win = {
            input = {
              keys = {
                ["<CR>"] = { "vsplit", mode = { "n", "i" } },
                ["<C-f>"] = { "vsplit", mode = { "n", "i" } },
              },
            },
            list = {
              keys = {
                ["<CR>"] = { "vsplit", mode = { "n", "i" } },
                ["<C-f>"] = { "vsplit", mode = { "n", "i" } },
              },
            },
          },
        })
      end,
      desc = "find: help",
      mode = { "n", "v" },
    },
    {
      "<leader>sH",
      function()
        Snacks.picker.highlights()
      end,
      desc = "find: highlight groups",
    },
    {
      "<leader>sk",
      function()
        Snacks.picker.keymaps()
      end,
      desc = "find: keymaps",
    },
    {
      "<leader>sr",
      function()
        Snacks.picker.recent()
      end,
      desc = "tele: resume",
    },
    {
      "<leader>sR",
      function()
        Snacks.picker.resume()
      end,
      desc = "tele: resume",
    },

    {
      "<leader>st",
      function()
        Snacks.picker.grep_word({
          search = vim.fn.input("search: "),
        })
      end,
      { desc = "find: text" },
    },

    {
      "<leader><c-s>",
      function()
        Snacks.picker.spelling()
      end,
      desc = "find: spelling",
    },
    {
      "<leader>sc",
      function()
        Snacks.picker.grep_word()
      end,
      desc = "Word (Root Dir)",
      mode = { "n", "v" },
    },
    {
      "<leader>sn",
      function()
        Snacks.picker.notifications()
      end,
    },
    {
      "<leader>su",
      function()
        Snacks.picker.undo()
      end,
    },
    -- {
    --   "<leader>tt",
    --   function()
    --     local get_tabs = function()
    --       local items = {}
    --
    --       for tabnr in ipairs(vim.api.nvim_list_tabpages()) do
    --         local ok, tab_cwd = pcall(vim.fn.getcwd, -1, tabnr)
    --
    --         if ok then
    --           local tab_dir = vim.fn.fnamemodify(tab_cwd, ":t")
    --           table.insert(items, { text = tabnr .. ": " .. (tab_dir or ""), tabnr = tabnr })
    --         end
    --       end
    --
    --       return items
    --     end
    --
    --     Snacks.picker.pick({
    --       focus = "list",
    --       finder = get_tabs,
    --       prompt = "Select tab: ",
    --       title = "Tabs",
    --       format = "text",
    --       layout = {
    --         preset = "dropdown",
    --         height = 50,
    --         hidden = { "preview" },
    --       },
    --
    --       win = {
    --         input = {
    --           keys = {
    --             ["<C-d>"] = { "closetab", mode = { "n", "i" } },
    --           },
    --         },
    --       },
    --
    --       actions = {
    --         confirm = function(picker, item)
    --           vim.api.nvim_set_current_tabpage(item.tabnr)
    --           picker:close()
    --         end,
    --         closetab = function(picker, item)
    --           vim.cmd("tabclose " .. item.tabnr)
    --           picker:find({ refresh = true })
    --         end,
    --       },
    --     })
    --   end,
    -- },
    -- {
    --   "<leader>to",
    --   function()
    --     local get_dirs = function()
    --       local global_cwd = vim.fn.getcwd(-1, -1)
    --       local items = {}
    --
    --       for name, type in vim.fs.dir(global_cwd) do
    --         if type == "directory" then
    --           table.insert(items, {
    --             filename = name,
    --             dir = global_cwd,
    --             text = name .. "/",
    --           })
    --         end
    --       end
    --
    --       return items
    --     end
    --
    --     Snacks.picker.pick({
    --       finder = get_dirs,
    --       prompt = "Select tab: ",
    --       title = "Tabs",
    --       layout = {
    --         preset = "dropdown",
    --         height = 50,
    --         hidden = { "preview" },
    --       },
    --
    --       format = function(item, picker)
    --         local a = Snacks.picker.util.align
    --
    --         local filename =
    --           ---@diagnostic disable-next-line: missing-fields
    --           Snacks.picker.format.filename({ text = "hello", dir = true, file = item.dir }, picker)
    --
    --         local win_id = vim.api.nvim_get_current_win() -- or any valid window ID
    --         local width = vim.api.nvim_win_get_width(win_id)
    --
    --         local gap = width - #item.text
    --
    --         for _, filename_segment in ipairs(filename) do
    --           gap = gap - #filename_segment[1]
    --         end
    --
    --         local ret = {
    --           { item.text },
    --           { a(" ", gap + 3) },
    --         }
    --
    --         vim.list_extend(ret, filename)
    --
    --         return ret
    --       end,
    --       -- win = {
    --       --   input = {
    --       --     keys = {
    --       --       ["<C-d>"] = { "closetab", mode = { "n", "i" } },
    --       --     },
    --       --   },
    --       -- },
    --
    --       actions = {
    --         confirm = function(picker)
    --           local selected_items = picker:selected({ fallback = true })
    --
    --           for _, selected_item in ipairs(selected_items) do
    --             local path = selected_item.dir .. "/" .. selected_item.filename
    --
    --             vim.cmd("tabnew " .. path)
    --             vim.cmd("tcd " .. path)
    --           end
    --
    --           picker:close()
    --         end,
    --       },
    --     })
    --   end,
    -- },
  },
}
