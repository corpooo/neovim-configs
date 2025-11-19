Crp.autocmd({
  group = "LSP_Core",
  when = "LspAttach",
  run = function(ev)
    local function map(lhs, rhs, desc, mode)
      mode = mode or "n"
      Crp.map(lhs, rhs, { mode = mode, buffer = ev.buf, desc = "lsp: " .. desc })
    end

    map("<leader>la", vim.lsp.buf.code_action, "code action")
    map("<leader>gd", vim.lsp.buf.declaration, "go to declaration")
    map("L", vim.diagnostic.open_float, "line diagnostics")

    --- @type table<string, { next: boolean, desc: string, severity?: vim.diagnostic.Severity }>
    local diagnostics_mappings = {
      ["]d"] = { next = true, desc = "next diagnostic" },
      ["[d"] = { next = false, desc = "prev diagnostic" },
      ["]e"] = { next = true, severity = "ERROR", desc = "next error" },
      ["[e"] = { next = false, severity = "ERROR", desc = "next error" },
      ["]w"] = { next = true, severity = "WARN", desc = "prev warning" },
      ["[w"] = { next = false, severity = "WARN", desc = "prev warning" },
    }

    for lhs, opts in pairs(diagnostics_mappings) do
      map(lhs, function()
        local severity = opts.severity and vim.diagnostic.severity[opts.severity] or nil

        vim.diagnostic.jump({
          count = (vim.v.count ~= 0 and vim.v.count or 1) * (opts.next and 1 or -1),
          float = true,
          severity = severity,
        })
      end, opts.desc, "nx")
    end

    vim.diagnostic.config({
      underline = true,
      update_in_insert = false,
      virtual_text = true,
      severity_sort = true,
      -- TODO: fix this
      -- signs = {
      -- 	text = {
      -- 		[vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
      -- 		[vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
      -- 		[vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
      -- 		[vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
      -- 	},
      -- },
      float = {
        header = "",
        source = true,
        border = "rounded",
        title = { { "  ", "DiagnosticFloatTitleIcon" }, { "Problems  ", "DiagnosticFloatTitle" } },
        -- TODO: fix this
        -- prefix = function(diag)
        -- 	local icns = {
        -- 		[vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
        -- 		[vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
        -- 		[vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
        -- 		[vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
        -- 	}
        --
        -- 	local level = vim.diagnostic.severity[diag.severity]
        -- 	local prefix = icns[diag.severity]
        -- 	return prefix, "Diagnostic" .. level:gsub("^%l", string.upper)
        -- end,
      },
      virtual_lines = false,
    })
  end,
})
