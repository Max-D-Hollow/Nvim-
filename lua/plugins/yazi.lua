return {
  -- yazi.nvim: Yazi file manager floating inside Neovim
  {
    "mikavilpas/yazi.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = "VeryLazy",
    keys = {
      {
        "<leader>-",
        function()
          require("yazi").yazi()
        end,
        desc = "Open Yazi file manager",
      },
    },
    opts = {
      open_for_directories = false,
    },
  },
}
