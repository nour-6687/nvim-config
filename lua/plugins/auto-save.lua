-- To toggle auto-save on/off
-- :ASToggle
-- To check for current state
-- :lua print(require("auto-save").is_enabled())

return {
  "Pocco81/auto-save.nvim",
  event = "BufReadPost", -- load only after a file is opened
  config = function()
    require("auto-save").setup({
      enabled = true, -- turn on auto-save
      execution_message = {
        message = function()
          -- Show the filename that was saved
          return "Auto-saved: " .. vim.fn.expand("%:t")
        end,
        dim = 0.18, -- opacity of the message
        cleaning_interval = 2000, -- message disappears after 2 seconds
      },
      trigger_events = { "InsertLeave", "TextChanged" }, -- save when leaving insert or changing text
    })
  end,
}
