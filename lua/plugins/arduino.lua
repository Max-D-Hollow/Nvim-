return {
  -- Arduino: keymaps for compile and upload (uses arduino-cli)
  -- Change the --fqbn to match your board if needed
  {
    "LazyVim/LazyVim",
    keys = {
      {
        "<leader>mc",
        function()
          vim.cmd("write")
          vim.fn.jobstart({
            "arduino-cli", "compile", "--fqbn", "arduino:avr:uno", vim.fn.expand("%:p:h"),
          }, {
            on_exit = function(_, code)
              if code == 0 then
                vim.notify("✅ Arduino compiled successfully!", vim.log.levels.INFO)
              else
                vim.notify("❌ Arduino compile failed", vim.log.levels.ERROR)
              end
            end,
          })
        end,
        desc = "Arduino compile",
      },
      {
        "<leader>mu",
        function()
          vim.cmd("write")
          local result = vim.fn.systemlist({ "arduino-cli", "board", "list", "--format", "json" })
          local ok, data = pcall(vim.json.decode, table.concat(result, ""))
          if ok and data and data.detected_ports then
            -- Buscar el puerto que tenga una placa detectada (matching_boards)
            local port = nil
            for _, p in ipairs(data.detected_ports) do
              if p.matching_boards and #p.matching_boards > 0 then
                port = p.port.address
                break
              end
            end
            if port then
              vim.fn.jobstart({
                "arduino-cli", "upload", "--fqbn", "arduino:avr:uno", "--port", port, vim.fn.expand("%:p:h"),
              }, {
                on_exit = function(_, code)
                  if code == 0 then
                    vim.notify("✅ Arduino subido por " .. port, vim.log.levels.INFO)
                  else
                    vim.notify("❌ Error al subir", vim.log.levels.ERROR)
                  end
                end,
              })
            else
              vim.notify("❌ No se detecta ninguna placa Arduino conectada", vim.log.levels.ERROR)
            end
          else
            vim.notify("❌ No se detecta ninguna placa Arduino conectada", vim.log.levels.ERROR)
          end
        end,
        desc = "Arduino upload (auto-detect port)",
      },
      {
        "<leader>ms",
        function()
          local result = vim.fn.systemlist({ "arduino-cli", "board", "list", "--format", "json" })
          local ok, data = pcall(vim.json.decode, table.concat(result, ""))
          if ok and data and data.detected_ports then
            local port = nil
            for _, p in ipairs(data.detected_ports) do
              if p.matching_boards and #p.matching_boards > 0 then
                port = p.port.address
                break
              end
            end
            if port then
              vim.cmd("tab ter arduino-cli monitor -p " .. port)
            else
              vim.notify("❌ No se detecta ninguna placa Arduino conectada", vim.log.levels.ERROR)
            end
          else
            vim.notify("❌ No se detecta ninguna placa Arduino conectada", vim.log.levels.ERROR)
          end
        end,
        desc = "Arduino serial monitor",
      },
    },
  },

  -- Arduino Language Server (LSP)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        arduino_language_server = {
          cmd = {
            "arduino-language-server",
            "-clangd", "clangd",
            "-cli", "arduino-cli",
            "-cli-config", vim.fn.expand("~/Library/Arduino15/arduino-cli.yaml"),
            "-fqbn", "arduino:avr:uno",
          },
          capabilities = {
            textDocument = { semanticTokens = vim.NIL },
            workspace = { semanticTokens = vim.NIL },
          },
        },
      },
    },
  },
}
