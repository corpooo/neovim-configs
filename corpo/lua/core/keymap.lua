vim.g.mapleader = " "
vim.g.maplocalleader = "," -- Local leader is <Space>

local function remove_defaults(maps)
  for mode, mappings in pairs(maps) do
    for _, mapping in ipairs(mappings) do
      local ok, err = pcall(vim.keymap.del, mode, mapping)

      if not ok then
        print(mode, mapping, err)
      end
    end
  end
end

remove_defaults({
  n = {
    "grr",
    "gra",
    "grn",
    "gri",
  },
  v = {
    "gra",
  },
})

-- save
Crp.map("<leader>w", "<cmd>wa<cr>", { mode = "n", desc = "buffer: save all" })
-- edit last buffer
Crp.map("<leader>'", "<cmd>e #<cr>", { mode = "n", desc = "buffer: alternate" })
-- quit
Crp.map("<leader>q", "<cmd>qa<cr>", { mode = "n", desc = "vim: quit" })
Crp.map("<leader>Q", "<cmd>qa!<cr>", { mode = "n", desc = "vim: quit all & abort" })

-- close window
Crp.map("<leader>c", "<cmd>close<cr>", { mode = "n", desc = "window: close" })

-- close buffer
Crp.map("<leader>x", "<cmd>bdelete<cr>", { mode = "n", desc = "buffer: close" })

-- clean paste
Crp.map("<C-p>", [["0p]], { mode = "nx", desc = "clipboard: paste" })
Crp.map("<C-p>", [[<esc>"0pa]], { mode = "i", desc = "clipboard: paste" })

Crp.map("gh", "_", { mode = "nx", desc = "go: start of line" })
Crp.map("gl", "$", { mode = "nx", desc = "go: end of line" })
Crp.map("j", "v:count == 0 ? 'gj' : 'j'", { mode = "n", desc = "Down", expr = true, silent = true })
Crp.map("k", "v:count == 0 ? 'gk' : 'k'", { mode = "n", desc = "Up", expr = true, silent = true })

Crp.map("<C-w>d", "<cmd>split<cr>", { mode = "n", desc = "split: horozontal" })
Crp.map("<C-w>s", "<cmd>vsplit<cr>", { mode = "n", desc = "split: vertical" })
-- Clear search with <esc>
Crp.map("<esc>", "<esc>:noh | let @/ = ''<cr>", { mode = "in", desc = "clear search" })

-- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
Crp.map("n", "'Nn'[v:searchforward].'zv'", { mode = "n", expr = true, desc = "search: next" })
Crp.map("n", "'Nn'[v:searchforward]", { mode = "x", expr = true, desc = "search: next" })
Crp.map("n", "'Nn'[v:searchforward]", { mode = "o", expr = true, desc = "search: next" })
Crp.map("N", "'nN'[v:searchforward].'zv'", { mode = "n", expr = true, desc = "search: prev" })
Crp.map("N", "'nN'[v:searchforward]", { mode = "x", expr = true, desc = "search: prev" })
Crp.map("N", "'nN'[v:searchforward]", { mode = "o", expr = true, desc = "search: prev" })

-- Add undo break-points
local breakpoints = {
  [","] = "comma",
  ["."] = "period",
  [":"] = "colon",
  [";"] = "semicolon",
  -- ["<bs>"] = "backspace",
}

for key, name in pairs(breakpoints) do
  Crp.map(key, key .. "<c-g>u", { mode = "i", desc = "undo: break at " .. name })
end

---@param character string
---@return function
local function modify_line_end_delimiter(character)
  local delimiters = { ",", ";" }
  return function()
    local line = vim.api.nvim_get_current_line()
    local last_char = line:sub(-1)
    if last_char == character then
      vim.api.nvim_set_current_line(line:sub(1, #line - 1))
    elseif vim.tbl_contains(delimiters, last_char) then
      vim.api.nvim_set_current_line(line:sub(1, #line - 1) .. character)
    else
      vim.api.nvim_set_current_line(line .. character)
    end
  end
end

Crp.map("<localleader>,", modify_line_end_delimiter(","), { mode = "n", desc = "add: ',' to end of line" })
Crp.map("<localleader>:", modify_line_end_delimiter(";"), { mode = "n", desc = "add: ';' to end of line" })

-- lists
Crp.map("<leader>.", "<cmd>lopen<cr>", { mode = "n", desc = "list: location" })
Crp.map("<leader>,", "<cmd>copen<cr>", { mode = "n", desc = "list: quickfix" })

-- lazy
Crp.map("<leader><leader>l", "<cmd>Lazy<cr>", { mode = "n", desc = "lazy: home" })
Crp.map("<leader><leader>m", "<cmd>Mason<cr>", { mode = "n", desc = "mason: home" })

local function insert_new_line(above)
  return function()
    vim.cmd("normal! mz") -- Set mark 'z' at current cursor position
    vim.fn.append(vim.fn.line(".") - (above and 1 or 0), "") -- Append an empty line above or below current
    vim.cmd("normal! `z") -- Go back to mark 'z'
    vim.cmd("delmarks z") -- Delete mark 'z'
  end
end

Crp.map("<C-o>", insert_new_line(false), { mode = "i", desc = "insert: new line below" })
Crp.map("<C-S-o>", insert_new_line(true), { mode = "i", desc = "insert: new line above" })

Crp.map("<leader>ui", "<cmd>Inspect<cr>", { desc = "treesitter: inspect" })
Crp.map("<leader>uI", "<cmd>InspectTree<cr>", { desc = "treesitter: inspect tree" })

vim.keymap.set("n", "g.", '/\\V\\C<C-r>"<CR>cgn<C-a><Esc>')
