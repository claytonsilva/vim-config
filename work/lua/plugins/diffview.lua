return {
  "sindrets/diffview.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
  config = function()
    require("diffview").setup({
      -- Você pode adicionar configurações personalizadas aqui dentro se quiser
    })
  end,
}
