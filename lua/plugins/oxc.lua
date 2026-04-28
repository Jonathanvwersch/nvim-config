return {
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}

      local oxfmt_filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "json",
        "jsonc",
        "yaml",
      }

      for _, ft in ipairs(oxfmt_filetypes) do
        opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
        table.insert(opts.formatters_by_ft[ft], 1, "oxfmt")
      end

      opts.formatters = opts.formatters or {}
      opts.formatters.oxfmt = vim.tbl_deep_extend("force", opts.formatters.oxfmt or {}, {
        condition = function(_, ctx)
          return #vim.fs.find({ ".oxfmtrc.jsonc", ".oxfmtrc.json" }, { path = ctx.filename, upward = true }) > 0
        end,
      })
    end,
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}

      local oxlint_filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
      }

      for _, ft in ipairs(oxlint_filetypes) do
        opts.linters_by_ft[ft] = { "oxlint" }
      end

      opts.linters = opts.linters or {}
      opts.linters.oxlint = vim.tbl_deep_extend("force", opts.linters.oxlint or {}, {
        condition = function(ctx)
          return #vim.fs.find({ ".oxlintrc.json" }, { path = ctx.filename, upward = true }) > 0
        end,
      })
    end,
  },
}
