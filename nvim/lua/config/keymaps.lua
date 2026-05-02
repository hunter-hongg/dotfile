local codecompanion_chat = require("config.function").codecompanion_chat
local make_window_resizer = require("config.function").make_window_resizer

-- Toggle Neo-tree file explorer
vim.keymap.set("n", "<C-t>", ":Neotree toggle<CR>", { desc = "Toggle Neo-tree file explorer" })

-- Search and restore a saved session
vim.keymap.set("n", "<leader>b", ":AutoSession search<CR>", { desc = "Search and restore a saved session" })

-- Map <leader>r{1-9} to resize window to 10%-90% width
for pct = 10, 90, 10 do
  local key = tostring(math.floor(pct / 10))
  vim.keymap.set(
    "n",
    "<Leader>r" .. key,
    make_window_resizer(pct),
    { desc = string.format("Resize window to %d%% width", pct) }
  )
end

-- Open CodeCompanion chat
vim.keymap.set("n", "<leader>co", codecompanion_chat, { desc = "Toggle CodeCompanion chat" })

-- Open Snacks dashboard
vim.keymap.set("n", "<C-d>", function()
  Snacks.dashboard()
end, { desc = "Open Snacks dashboard" })

-- Open File Picker
vim.keymap.set("n", "<C-p>", function()
  Snacks.picker.files()
end, { desc = "Open File Picker" })
