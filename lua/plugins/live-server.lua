return {
  -- live-server.nvim: servidor local con live reload (como Live Server de VS Code)
  {
    "selimacerbas/live-server.nvim",
    dependencies = {
      "folke/which-key.nvim",
      "nvim-telescope/telescope.nvim",
    },
    opts = {
      default_port = 8000,
      open_on_start = true,
      live_reload = {
        enabled = true,
        inject_script = true,
        debounce = 120,
        css_inject = true,
      },
    },
    keys = {
      { "<leader>ls", "<cmd>LiveServerStart<cr>",      desc = "LiveServer: Iniciar" },
      { "<leader>lo", "<cmd>LiveServerOpen<cr>",       desc = "LiveServer: Abrir en navegador" },
      { "<leader>lr", "<cmd>LiveServerReload<cr>",     desc = "LiveServer: Recargar forzado" },
      { "<leader>lt", "<cmd>LiveServerToggleLive<cr>", desc = "LiveServer: Pausar/reanudar" },
      { "<leader>lS", "<cmd>LiveServerStop<cr>",       desc = "LiveServer: Detener" },
      { "<leader>lA", "<cmd>LiveServerStopAll<cr>",    desc = "LiveServer: Detener todos" },
    },
  },
}
