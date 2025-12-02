-- File: ~/.config/nvim/lua/plugins/treesitter.lua

return {
  -- This targets the existing 'nvim-treesitter/nvim-treesitter' plugin
  "nvim-treesitter/nvim-treesitter",

  -- Override the options. This table will be merged with the default LazyVim options.
  -- LazyVim already has a 'config' function that handles the require(...).setup(opts) call.
  opts = {
    ensure_installed = {
      "html",
      "css",
      "javascript",
      "typescript",
      "lua",
    },

    -- It's best to omit highlight and indent here, as LazyVim already enables them
    -- by default. Only include them if you explicitly need to change the setting.
  },
}
