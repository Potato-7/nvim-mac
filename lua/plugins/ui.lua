return {
  -- ほかの UI 系プラグイン設定と並べて…
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy", -- 遅延読み込みタイミングはお好みで
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        icons_enabled = true,
        theme = "auto", -- カラースキームに合わせて自動選択
        globalstatus = true, -- Neovim 0.7+ のグローバルステータス
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
      },
      sections = {
        -- 左端：モード表示（色＋アイコン付き）
        lualine_a = {
          {
            "mode",
            fmt = function(str)
              -- フルモード名を大文字に
              return str:upper()
            end,
            icon = "",
            -- モードごとの色は自動 or カラースキーム由来
          },
        },
        -- Git情報
        lualine_b = { "branch", "diff" },
        -- ファイル名
        lualine_c = {
          {
            "filename",
            file_status = true,
            path = 1,
          },
        },
        -- 右側：診断／エンコーディング／改行コード
        lualine_x = { "diagnostics", "encoding", "fileformat" },
        -- ファイルタイプ
        lualine_y = { "filetype" },
        -- 行・列番号など
        lualine_z = { "location" },
      },
      inactive_sections = {
        -- 非アクティブ時は最低限だけ
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
    },
  },
}
