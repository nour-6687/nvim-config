-- There is a import line that enables prettier in the lazy.lua file in spec table and it can work fine without this code here
-- But may be there more further customizations
-- If you plan to customize conform.nvim further (extra formatters, chaining tools like eslint_d + prettier), then keep your conform.lua and it will merge with the extra’s config.
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
    },
  },
}
