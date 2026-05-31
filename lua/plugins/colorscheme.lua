return {
  -- Tema / Colorscheme
  -- Lee el nombre del tema desde lua/config/colorscheme.lua
  -- 🎯 Para cambiar el tema, edita ese archivo (no este)
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = require("config.colorscheme"),
    },
  },
}
