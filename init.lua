-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("custom.lsp")

vim.cmd([[colorscheme solarized-osaka]])
vim.g.lazyvim_check_order = false
vim.o.winbar = "%=%m | %t"

local winbar = vim.api.nvim_get_hl_by_name("WinBar", true)
local winbarnc = vim.api.nvim_get_hl_by_name("WinBarNC", true)

vim.api.nvim_set_hl(0, "WinBar", { fg = winbar.foreground })
vim.api.nvim_set_hl(0, "WinBarNC", { fg = winbar.foreground })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#5b676b" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#e8edef" })

vim.api.nvim_set_hl(0, "TabLine", { bg = "NONE" })
vim.api.nvim_set_hl(0, "TabLineSel", { bg = "NONE" })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })

-- ks
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWinEnter" }, {
  pattern = { "*.md", "*markdown" },
  callback = function()
    vim.opt_local.spell = false
  end,
})
