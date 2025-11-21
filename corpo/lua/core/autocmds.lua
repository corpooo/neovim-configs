-- Check if we need to reload the file when it changed
Crp.autocmd({
  group = "Checktime",
  when = { "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" },
  run = function()
    if vim.o.buftype ~= "nofile" then
      vim.cmd("checktime")
    end
  end,
})

-- Highlight on yank
Crp.autocmd({
  group = "HiglightYank",
  when = "TextYankPost",
  run = function()
    (vim.hl or vim.highlight).on_yank()
  end,
})

-- go to last loc when opening a buffer
Crp.autocmd({
  group = "LastLoc",
  when = "BufReadPost",
  run = function(event)
    local exclude = { "gitcommit" }
    local buf = event.buf

    if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].crp_last_loc then
      return
    end

    vim.b[buf].crp_last_loc = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)

    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- close some filetypes with <q>
Crp.autocmd({
  group = "CloseWithQ",
  when = "FileType",
  pattern = {
    "PlenaryTestPopup",
    "checkhealth",
    "about",
    "gitsigns-blame",
    "grug-far",
    "help",
    "lspinfo",
    "neotest-output",
    "neotest-output-panel",
    "neotest-summary",
    "notify",
    "qf",
    "spectre_panel",
    "startuptime",
    "tsplayground",
  },
  run = function(event)
    vim.bo[event.buf].buflisted = false

    local function clean_del()
      vim.cmd("close")
      pcall(vim.api.nvim_buf_delete, event.buf, { force = true })
    end

    vim.schedule(function()
      local map_opts = {
        buffer = event.buf,
        silent = true,
        desc = "Quit buffer",
      }

      vim.keymap.set("n", "q", clean_del, map_opts)
      vim.keymap.set("n", "<leader>c", clean_del, map_opts)
    end)
  end,
})

Crp.autocmd({
  group = "HelpAutoSplit",
  when = "FileType",
  pattern = "help",
  run = function()
    local current_win = vim.api.nvim_get_current_win()

    local rows = vim.api.nvim_win_get_height(current_win)
    local cols = vim.api.nvim_win_get_width(current_win)

    vim.wo.wrap = true

    vim.cmd.wincmd(rows > (cols / 3) and "J" or "L")
  end,
})

Crp.autocmd({
  group = "CheckGitRepo",
  when = { "VimEnter", "DirChanged" },
  run = function()
    vim.g.is_git_repo = vim.fn.system("git rev-parse --is-inside-work-tree"):match("true")
  end,
})

-- Crp.autocmd({
--   group = "HideTmuxStatusBar",
--   when = { "VimEnter", "FocusGained" },
--   run = function()
--     vim.fn.system("tmux set -g status off")
--   end,
-- })
--
-- Crp.autocmd({
--   group = "ShowTmuxStatusBar",
--   when = { "VimLeavePre", "FocusLost" },
--   run = function()
--     vim.fn.system("tmux set -g status on")
--   end,
-- })
