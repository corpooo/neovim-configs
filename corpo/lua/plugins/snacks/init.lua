return {
  {
    "folke/snacks.nvim",
    priority = 2000,
    lazy = false,
    dependencies = { "echasnovski/mini.icons" },
    ---@type snacks.Config
    opts = {
      bigfile = { enabled = true },
      explorer = { enabled = true, replace_netrw = false },
      indent = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true, animate = { duration = { step = 5, total = 50 } } },
      statuscolumn = { enabled = true },
      words = { enabled = true },
      toggle = { enabled = true, wk_desc = {
        enabled = "disable: ",
        disabled = "enable: ",
      } },
      profiler = { enabled = true },
      styles = {
        notification = { wo = { wrap = true } },
      },

      picker = { enabled = true },
      lazygit = { enabled = true },
      dashboard = { enabled = true },
    },
    init = function()
      Crp.autocmd({
        group = "LSP_Snacks",
        when = "LspAttach",
        run = function(ev)
          local function map(lhs, rhs, desc, mode)
            mode = mode or "n"
            Crp.map(lhs, rhs, { mode = mode, buffer = ev.buf, desc = "lsp: " .. desc })
          end

          local function pick(lhs, picker, desc)
            assert(Snacks.picker[picker] ~= nil, ("lsp pick: picker %s not found"):format(picker))

            if not Snacks.picker[picker] then
              return
            end

            map(lhs, function()
              Snacks.picker[picker]({ layout = { preset = "select" } })
            end, desc)
          end

          pick("gd", "lsp_definitions", "go to definition")
          pick("gD", "lsp_type_definitions", "go to type definition")
          pick("gr", "lsp_references", "go to references")
          pick("gI", "lsp_implementations", "go to implementations")
        end,
      })

      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          -- Setup some globals for debugging (lazy-loaded)
          _G.dd = function(...)
            Snacks.debug.inspect(...)
          end

          _G.bt = function()
            Snacks.debug.backtrace()
          end

          -- Override print to use snacks for `:=` command
          if vim.fn.has("nvim-0.11") == 1 then
            vim._print = function(_, ...)
              dd(...)
            end
          else
            vim.print = _G.dd
          end

          -- Create some toggle mappings
          Snacks.toggle.option("spell", { name = "spelling" }):map("<leader>us")
          Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
          Snacks.toggle.diagnostics():map("<leader>ud")
          Snacks.toggle.line_number():map("<leader>ul")
          Snacks.toggle.treesitter():map("<leader>uT")
          Snacks.toggle.inlay_hints():map("<leader>uh")
          Snacks.toggle.indent():map("<leader>ug")
          Snacks.toggle.dim():map("<leader>uD")
          Snacks.toggle.zoom():map("<leader>uz")
          Snacks.toggle.zen():map("<leader>uZ")
          Snacks.toggle.profiler():map("<leader>P")
          Snacks.toggle.profiler_highlights():map("<leader>up")
        end,
      })
    end,
  },
  require("plugins.snacks.picker").plugin,
  require("plugins.snacks.lazygit").plugin,
  require("plugins.snacks.dashboard").plugin,
  require("plugins.snacks.words").plugin,
}
