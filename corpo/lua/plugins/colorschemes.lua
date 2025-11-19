Crp.colorscheme = "kanagawa"

local get_theme = function(url, opts)
  local theme_name = opts.name

  if Crp.colorscheme ~= theme_name then
    return { url }
  end

  return vim.tbl_deep_extend("force", opts, {
    url,
    lazy = false,
    priority = 1000,
    init = function()
      vim.cmd.colorscheme(theme_name)
    end,
  })
end

return {
  get_theme("olivercederborg/poimandres.nvim", {
    name = "poimandres",
    opts = {
      bold_vert_split = true,
      disable_background = true,
      disable_float_background = true,
    },
  }),
  get_theme("eldritch-theme/eldritch.nvim", {
    name = "eldritch",
    opts = {
      transparent = true,
      terminal_colors = true,
    },
  }),
  get_theme("datsfilipe/vesper.nvim", {
    name = "vesper",
    opts = {
      transparent = true,
    },
  }),
  get_theme("rose-pine/neovim", {
    name = "rose-pine",
    opts = {
      dim_inactive_windows = false,
      styles = {
        transparency = true,
        italics = false,
      },
    },
  }),
  get_theme("rebelot/kanagawa.nvim", {
    name = "kanagawa",
    opts = {
      colors = {
        theme = { all = { ui = { bg_gutter = "none" } } },
      },
      transparent = true,
      overrides = function(colors)
        local theme = colors.theme
        return {
          -- Normal = { bg = "#000000" },
          -- Visual = { bg = "#FFFFFF", fg = colors.palette.sumiInk0 },
          CursorLine = {
            bg = colors.palette.sumiInk1, --[[ underline = true ]]
          },
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },
          DiagnosticSignHint = { bg = "none" },
          DiagnosticSignInfo = { bg = "none" },
          DiagnosticSignWarn = { bg = "none" },
          DiagnosticSignError = { bg = "none" },
          Cursor = { reverse = true },
          StatusLine = { bg = "none" },
          StatusLineNC = { bg = "none" },
          Pmenu = { bg = "none" },
          BlinkCmpMenuBorder = { bg = "none" },
          SnacksIndent = { fg = colors.palette.sumiInk1 },
          TabLine = { bg = "none" },
          TabLineFill = { bg = "none" },
          WinSeparator = { fg = colors.palette.springBlue },

          NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },

          LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
        }
      end,
    },
  }),
  get_theme("cryptomilk/nightcity.nvim", {}),
}
