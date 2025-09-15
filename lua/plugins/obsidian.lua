return {
  {
    "epwalsh/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      workspaces = {
        { name = "Hiroki", path = "~/Obsidian/Hiroki" },
      },
      disable_frontmatter = false,
      daily_notes = {
        folder = "08_Daily",
        default_tags = {},
      },
    },
  },
}
