_G.Crp = {}

require("core.api-wrappers")
require("core.keymap")
require("core.options")
require("core.autocmds")
require("core.lsp")
require("core.lazy")

-- Set the main background color to none
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- Set the background for text that is not part of a buffer
-- vim.api.nvim_set_hl(0, "NonText", { bg = "none" })

-- You may also need to clear other related groups:
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" }) -- For floating windows (like LSP/plugin popups)
-- vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" }) -- For the borders of floating windows
