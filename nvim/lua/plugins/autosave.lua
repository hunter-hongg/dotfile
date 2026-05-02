return {
  {
    "okuuva/auto-save.nvim",
    event = { "InsertLeave", "TextChanged" },
    config = function()
      require("auto-save").setup({
        enabled = true,
        trigger_events = { "InsertLeave", "TextChanged" },
        debounce_delay = 1000, -- 1 second debounce after last change
        write_all_buffers = false, -- only save current buffer
        condition = function(buf)
          local buftype = vim.bo[buf].buftype
          local filetype = vim.bo[buf].filetype
          -- Don't save special buffers
          if buftype ~= "" then
            return false
          end
          -- Don't save certain filetypes
          local ignored_filetypes = { "neo-tree", "TelescopePrompt", "toggleterm", "quickfix" }
          if vim.tbl_contains(ignored_filetypes, filetype) then
            return false
          end
          return true
        end,
        notify = {
          messages = {
            enabled = false,
          },
        },
        callbacks = {
          -- Show a subtle message on save
          after_save = function()
            vim.notify("💾 Saved", vim.log.levels.INFO, { title = "auto-save", timeout = 500 })
          end,
        },
      })
    end,
  },
}
