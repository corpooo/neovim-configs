local git_smart_picker = function()
  local project_files_opts = {
    layout = { preset = "ivy", preview = "main", hidden = { "preview" } },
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
  ---@type snacks.Config
  opts = {
    dashboard = {
      enabled = true,
      preset = {
        keys = {
          { icon = " ", key = "r", desc = "Restore Session", section = "session" },
          { icon = " ", key = "f", desc = "Find File", action = git_smart_picker },
          {
            icon = " ",
            key = "R",
            desc = "Recent Files",
            action = function()
              Snacks.picker.recent()
            end,
          },
          { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
    },
  },
}
