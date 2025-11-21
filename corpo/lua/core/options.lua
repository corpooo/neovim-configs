-- TODO: Go through all options again
local opt = vim.opt

vim.schedule(function()
  opt.clipboard = "unnamedplus"
end)
opt.breakindent = true -- Enable break indent
opt.inccommand = "split" -- Preview substitutions live, as you type!
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 0 -- Hide * markup for bold and italic, but not markers with substitutions
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.cursorline = true -- Enable highlighting of the current line
opt.expandtab = true -- Use spaces instead of tabs
opt.grepformat = "%f:%l:%c:%m"
opt.grepprg = "rg --vimgrep"
opt.ignorecase = true -- Ignore case
opt.jumpoptions = "view"
-- opt.laststatus = 0 -- global statusline
opt.laststatus = 2 -- global statusline
opt.linebreak = true -- Wrap lines at convenient points
opt.list = true -- Show some invisible characters (tabs...
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", precedes = "«", extends = "»" }
opt.mouse = "a" -- Enable mouse mode
opt.number = true -- Print line number
opt.pumblend = 0 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup
opt.relativenumber = true -- Relative line numbers
opt.ruler = false -- Disable the default ruler
opt.scrolloff = 8 -- Lines of context
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
opt.shiftround = true -- Round indent
opt.shiftwidth = 2 -- Size of an indent
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.showmode = false -- Dont show mode since we have a statusline
opt.sidescrolloff = 8 -- Columns of context
opt.signcolumn = "yes" -- Always show the signcolumn, otherwise it would shift the text each time
opt.smartcase = true -- Don't ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.splitbelow = true -- Put new windows below current
opt.splitkeep = "screen"
opt.splitright = true -- Put new windows right of current
-- opt.statuscolumn = [[%!v:lua.require'snacks.statuscolumn'.get()]]
opt.tabstop = 2 -- Number of spaces tabs count for
opt.termguicolors = true -- True color support
opt.timeoutlen = vim.g.vscode and 1000 or 500 -- Lower than default (1000) to quickly trigger which-key
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200 -- Save swap file and trigger CursorHold
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.wildmode = "longest:full,full" -- Command-line completion mode
opt.winminwidth = 5 -- Minimum window width
opt.wrap = false -- Disable line wrap
opt.smoothscroll = true

opt.swapfile = false

--[[
When the spell option is enabled, Vim will start checking the spelling of words in the buffer. 
Misspelled words will be highlighted using specific highlight groups (like SpellBad, SpellCap, SpellRare, SpellLocal).
]]
opt.spell = true
opt.spelllang = "en_gb"

opt.fillchars = {
  -- vert = " ", -- vertical split
  -- horiz = " ", -- horizontal split
  -- horizup = " ", -- top of a horizontal split
  -- horizdown = " ", -- bottom of a horizontal split
  vertleft = " ", -- left of a vertical split
  vertright = " ", -- right of a vertical split
  eob = " ", -- suppress ~ at EndOfBuffer
  diff = "⣿", -- alternatives = ⣿ ░ ─
  msgsep = " ", -- alternatives: ‾ ─
  fold = "y",
  foldopen = "▼", -- '▼'
  foldclose = "▶", -- '▶'
  foldsep = "x",
}

opt.autoindent = true

opt.foldcolumn = "1" -- '0' is not bad
opt.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
opt.foldlevelstart = 99
opt.foldenable = true
opt.showtabline = 0

-- Use bash syntax highlighting for zsh files
vim.treesitter.language.register("bash", "zsh")

opt.autoread = true

vim.o.winborder = "rounded"
