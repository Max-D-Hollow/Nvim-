return {
  -- opencode.nvim: IA agents inside Neovim
  {
    "sudo-tee/opencode.nvim",
    config = function()
      require("opencode").setup({
        preferred_picker = nil,
        preferred_completion = nil,
        default_global_keymaps = true,
        default_mode = "build",
        opencode_executable = "opencode",
      })
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
          anti_conceal = { enabled = false },
          file_types = { "markdown", "opencode_output" },
        },
        ft = { "markdown", "opencode_output" },
      },
    },
  },
}
