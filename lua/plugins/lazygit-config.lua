-- stylua: ignore start
-- nvim v0.8.0
return {
    "kdheepak/lazygit.nvim",
    lazy = true,
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },
    -- optional for floating window border decoration
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    -- setting the keybinding for LazyGit with 'keys' is recommended in
    -- order to load the plugin when the command is run for the first time
    keys = {
        { "<leader>G", "<cmd>LazyGit<cr>", desc = "LazyGit" }
    }
}
--return {
--  "kdheepak/lazygit.nvim",
--  lazy = false,
--  -- cmd = {
--  --   "LazyGit",
--  --   "LazyGitConfig",
--  --   "LazyGitCurrentFile",
--  --   "LazyGitFilter",
--  --   "LazyGitFilterCurrentFile",
--  -- },
--  dependencies = {
--    "nvim-lua/plenary.nvim",
--  },
--  config = function ()
--				require("lazygit").setup({
--						direction = "float",
--						float_opts = {
--								border = "double",
--								width = math.floor(vim.o.columns * 0.4),
--								height = math.floor(vim.o.lines * 0.4),
--								winblend = 0,
--						},
--				})
--  end,
----   opts = {
----      direction = "float",
----      float_opts = {
----         border = "double",
--        -- width = math.floor(vim.o.columns * 0.4),
--        -- height = math.floor(vim.o.lines * 0.4),
--        -- winblend = 0,
----      },
----  },
--  keys = {
--    { "<leader>G", "<cmd>LazyGit<CR>", desc = "Open lazy git" },
--  },
--}
-- stylua: ignore end
