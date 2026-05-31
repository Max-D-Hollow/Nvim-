return {
  -- spectre.nvim: search and replace across project
  {
    "nvim-pack/nvim-spectre",
    keys = {
      {
        "<leader>s",
        function()
          require("spectre").open()
        end,
        desc = "Open Spectre (search & replace)",
      },
    },
  },
}
