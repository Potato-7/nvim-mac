-- Options are automatically loaded before lazy.nvim startup Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.lazyvim_prettier_needs_config = true
vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_cmp = "nvim-cmp"
vim.opt.listchars:append({
  tab = "  ",
  trail = " ",
  space = " ",
  extends = ">",
  precedes = "<",
  nbsp = "+",
})
vim.opt.list = true

vim.g.mapleader = " "

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.number = true
vim.o.relativenumber = true
vim.opt.title = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.hlsearch = true
vim.opt.backup = false
vim.opt.showcmd = true
vim.opt.cmdheight = 0
vim.opt.laststatus = 3
vim.opt.expandtab = false
vim.opt.scrolloff = 5
-- 任意：必要なときだけロード PowerShell (Core) があれば pwsh.exe、なければ従来の powershell.exe
vim.opt.shell = vim.fn.executable("pwsh.exe") == 1 and "pwsh.exe" or "powershell.exe"

-- PowerShell を非対話／UTF-8 モードで起動
vim.opt.shellcmdflag = table.concat({
  "-NoLogo",
  "-NoProfile",
  "-NonInteractive",
  "-ExecutionPolicy RemoteSigned",
  "-Command",
}, " ")

-- stderr も含めて UTF-8 で受け取り、最後にシェルの終了コードを返す
vim.opt.shellredir = [[2>&1 | Out-File -FilePath %s -Encoding UTF8; exit $LastExitCode]]

-- make や filter 時のパイプも同様に
vim.opt.shellpipe = [[2>&1 | Out-File -FilePath %s -Encoding UTF8; exit $LastExitCode]]

-- 引用／クオートまわりは空に
vim.opt.shellquote = ""
vim.opt.shellxquote = ""
-- vim.opt.shell = "cmd.exe"
-- vim.opt.shellcmdflag = "/c"
-- vim.opt.shellredir = "> %s 2>&1"
-- vim.opt.shellpipe = "2>&1 | tee %s"
-- vim.opt.shell = [[C:\Users\htateyam\PowerShell-7.5.1-win-x64\pwsh.exe]]
-- vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy Bypass -Command"
-- vim.opt.shellredir = "2>&1 | Out-File -FilePath %s -Encoding UTF8; exit $LastExitCode"
-- vim.opt.shellpipe = "2>&1 | Out-File -FilePath %s -Encoding UTF8; exit $LastExitCode"
-- vim.opt.shellquote = ""
-- vim.opt.shellxquote = ""
vim.opt.backupskip = { "/tmp/*", "/private/tmp/*" }
vim.opt.inccommand = "split"
vim.opt.ignorecase = true -- Case insensitive searching UNLESS /C or capital in search
vim.opt.smarttab = true
vim.opt.breakindent = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false -- No Wrap lines
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.path:append({ "**" }) -- Finding files - Search down into subshfolders
vim.opt.wildignore:append({ "*/node_modules/*" })
vim.opt.splitbelow = true -- Put new windows below current
vim.opt.splitright = true -- Put new windows right of current
vim.opt.splitkeep = "cursor"
vim.opt.mouse = "a"
vim.opt.clipboard = ""

-- Undercurl
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

-- Add asterisks in block comments
vim.opt.formatoptions:append({ "r" })

-- if vim.fn.has("nvim-0.8") == 1 then
--   vim.opt.cmdheight = 1
-- end

-- File types
vim.filetype.add({
  extension = {
    mdx = "mdx",
  },
})

--vim.api.nvim_create_autocmd("FileType", {
--  pattern = "markdown",
--  callback = function()
--    vim.opt_local.spell = false
--  end,
--})
