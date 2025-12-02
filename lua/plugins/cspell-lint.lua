return {
  "mfussenegger/nvim-lint",
  opts = function(_, opts)
    opts.linters = opts.linters or {}

    opts.linters.cspell = {
      cmd = "cspell",
      stdin = false,
      args = { "--no-color", "--no-progress", "--no-summary", "stdin" },
    }

    opts.linters_by_ft = vim.tbl_extend("force", opts.linters_by_ft or {}, {
      javascript = { "cspell" },
      javascriptreact = { "cspell" },
      typescript = { "cspell" },
      typescriptreact = { "cspell" },
      html = { "cspell" },
      java = { "cspell" },
      php = { "cspell" },
      lua = { "cspell" },
      python = { "cspell" },
      markdown = { "cspell" },
    })

    return opts
  end,
}
