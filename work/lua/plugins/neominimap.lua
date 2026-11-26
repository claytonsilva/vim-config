return {
  {
    ---@module "neominimap.config.meta"
    "Isrothy/neominimap.nvim",
    dependencies = { "lewis6991/gitsigns.nvim" },
  },

  -- lazyvim.plugins.extras.editor.mini-diff disables gitsigns; neominimap reads hunks via gitsigns
  {
    "lewis6991/gitsigns.nvim",
    enabled = true,
  },
  {
    "nvim-mini/mini.diff",
    enabled = false,
  },
}
