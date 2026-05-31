return {
  -- transparent.nvim: make nvim background match terminal transparency
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat",
          "FloatBorder",
          "Folded",
          "MsgArea",
        },
      })
      vim.g.transparent_enabled = true
      require("transparent").clear()
    end,
  },
}
