-- Options are automatically loaded before lazy.nvim startup
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- ⚙️  Opciones básicas visibles y fáciles de ajustar

-- Números de línea
vim.opt.number = true          -- Números absolutos
vim.opt.relativenumber = true  -- Números relativos (útil para movimientos)

-- Tabulación / indentación
vim.opt.tabstop = 2            -- Ancho del tabulador
vim.opt.shiftwidth = 2         -- Ancho de indentación
vim.opt.expandtab = true       -- Usar espacios en lugar de tabs
vim.opt.softtabstop = 2        -- Tabulación suave

-- Búsqueda
vim.opt.hlsearch = true        -- Resaltar resultados
vim.opt.incsearch = true       -- Búsqueda incremental
vim.opt.ignorecase = true      -- Ignorar mayúsculas
vim.opt.smartcase = true       -- Sensible si hay mayúsculas

-- Apariencia / splits
vim.opt.splitright = true      -- Split vertical a la derecha
vim.opt.splitbelow = true      -- Split horizontal abajo
vim.opt.signcolumn = "yes"     -- Siempre mostrar columna de signos (git, diagnóstico)
vim.opt.wrap = false           -- No cortar líneas largas

-- Portapapeles (usa el del sistema)
vim.opt.clipboard = "unnamedplus"
