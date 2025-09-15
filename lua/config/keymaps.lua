-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps hererocks

local keymap = vim.keymap
local opts = { noremap = true, silent = true }
-- Increment/decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Delete a word backwards
-- keymap.set("n", "dw", 'vb"_d')
keymap.set("n", "H", "H", opts)
keymap.set("n", "L", "L", opts)
-- Select all
keymap.set("n", "<C-a>", "gg<S-v>G")

-- Save with root permission (not working for now)
--vim.api.nvim_create_user_command('W', 'w !sudo tee > /dev/null %', {})

-- Disable continuations
-- keymap.set("n", "<Leader>o", "o<Esc>^Da", opts)
-- keymap.set("n", "<Leader>O", "O<Esc>^Da", opts)

-- Jumplist
-- keymap.set("n", "<C-m>", "<C-i>", opts)

-- New tab
keymap.set("n", "te", ":tabedit<Return>")
keymap.set("n", "<tab>", ":tabnext<Return>", opts)
keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)
-- Split window
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)
-- Move window
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Resize window
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-m>+")
keymap.set("n", "<C-w><down>", "<C-w>-")

-- Buffer
keymap.set("n", "}", ":bnext<CR>", opts)
keymap.set("n", "{", ":bprev<CR>", opts)

-- terminal
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)

-- obsidian
vim.keymap.set("n", "<leader>oo", ":ObsidianOpen<CR>", { desc = "Open Obsidian Valut" })
vim.keymap.set("n", "<leader>of", ":ObsidianFollowLink<CR>", { desc = "Obsidian Follow Link" })
vim.keymap.set("n", "<leader>ot", ":ObsidianToggleCheckbox<CR>", { desc = "Obsidian Toggle Checkbox" })
vim.keymap.set("n", "<leader>od", ":ObsidianToday<CR>", { desc = "Obsidian Open Today's Daily Note" })
vim.keymap.set("n", "<leader>os", ":ObsidianSearch<CR>", { desc = "Obsidian Search (using ripgrep)" })

-- debug
vim.keymap.set("n", "<leader>dC", require("dap").clear_breakpoints, { desc = "DAP: clear all clear_breakpoints" })

-- Other
vim.api.nvim_create_user_command("ToggleAutoformat", function()
  require("craftzdog.lsp").toggleAutoformat()
end, {})

-- Emacs風カーソル移動
vim.keymap.set("i", "<C-e>", "<End>",  { desc = "Insert End" })
vim.keymap.set("i", "<C-a>", "<Home>", { desc = "Insert Home" })
vim.keymap.set("i", "<C-b>", "<Left>", { desc = "Insert Left" })
vim.keymap.set("i", "<C-f>", "<Right>",{ desc = "Insert Right" })
vim.keymap.set("n", "<F14>", "<C-r>", {desc = "Redo"})
vim.keymap.set("n", "<S-F2>", "<C-r>", { desc = "Redo (alt)" })

--keymap.set("n", "<C-j>", function()
--  vim.diagnostic.goto_next()
--end, opts)

keymap.set("n", "<leader>r", function()
  require("craftzdog.hsl").replaceHexWithHSL()
end)

keymap.set("n", "<leader>i", function()
  require("craftzdog.lsp").toggleInlayHints()
end)

-- copy path
-- 絶対パスをコピー（<Space> y p）
vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify("Copied absolute path: " .. path)
end, { desc = "Copy absolute file path to clipboard" })

-- 相対パスをコピー（<Space> y r）
vim.keymap.set("n", "<leader>yr", function()
  local rel = vim.fn.expand("%:.")
  vim.fn.setreg("+", rel)
  vim.notify("Copied relative path: " .. rel)
end, { desc = "Copy relative file path to clipboard" })


