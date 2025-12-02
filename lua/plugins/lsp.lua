return {
  -- We are customizing the existing 'neovim/nvim-lspconfig' plugin
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- This targets the emmet_language_server
        emmet_language_server = {
          -- Configuration for the server goes here
          settings = {
            emmet = {
              -- This array tells the server to map these non-standard filetypes
              -- to the 'html' or 'css' syntax engine.
              includeLanguages = {
                ["javascriptreact"] = "html", -- For JSX
                ["typescriptreact"] = "html", -- For TSX
              },
            },
          },
        },
      },
    },
  },
}
