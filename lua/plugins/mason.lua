return {
  -- Mason: gestiona instalación de LSP servers, linters y formatters
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- Arduino / C++
        "arduino-language-server",
        "clangd",
        -- JavaScript / TypeScript / React
        "typescript-language-server",
        -- Python
        "pyright",
        -- Lua (para la propia config de Neovim)
        "lua-language-server",
        -- Formateo
        "prettier",
      },
    },
  },
}
