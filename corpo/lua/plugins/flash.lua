---@class FlashKeymap
---@field mode? ("n"|"x"|"o"|"v"|"c")[]
---@field opts? Flash.State.Config
---@field [1] string
---@field [2] string
---@param args FlashKeymap
---@return table
local function key(args)
  local lhs = args[1]
  local cmd = args[2]
  local mode = args.mode or { "n", "x", "o" }
  local opts = args.opts or {}

  return {
    lhs,
    function()
      require("flash")[cmd](opts)
    end,
    mode = mode,
    desc = "flash: " .. cmd,
  }
end

return {
  {
    "folke/flash.nvim",
    event = "BufReadPost",
    opts = {
      label = {
        -- rainbow = { enabled = true },
      },
      modes = {
        char = {
          jump_labels = true,
          multi_line = false,
          search = { wrap = true },
          jump = { autojump = true },
        },
      },
    },
    keys = {
      key({ "<C-s>", "jump" }),
      key({ "S", "treesitter" }),
      key({ "r", "remote", mode = { "o" } }),
      key({ "<C-s>", "toggle", mode = { "c" } }),
    },
  },
}
