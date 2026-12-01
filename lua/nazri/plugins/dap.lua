return {
  {
    "mfussenegger/nvim-dap",
    event = "VeryLazy",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "rcarriga/nvim-dap-ui",
      "leoluz/nvim-dap-go",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup({
        icons = { expanded = "▾", collapsed = "▸" },
        mappings = {
          expand = { "<CR>", "<2-LeftMouse>" },
          open = "o",
          remove = "d",
          edit = "e",
          repl = "r",
        },
        layouts = {
          {
            elements = { "scopes", "breakpoints", "stacks", "watches" },
            size = 40,
            position = "left",
          },
          {
            elements = { "repl", "console" },
            size = 15,
            position = "bottom",
          },
        },
      })

      require("dap-go").setup({
        delve = {
          output_mode = "remote",
        },
      })

      dap.configurations.go = {
        {
          type = "go",
          name = "Attach",
          mode = "local",
          request = "attach",
          processId = require("dap.utils").pick_process,
        },
        {
          type = "go",
          name = "Debug",
          request = "launch",
          program = "${fileDirname}",
          outputMode = "remote",
          env = vim.empty_dict(),
          args = {},
        },
      }

      local function watch_byte_string()
        local expr = vim.fn.input("Byte expression: ")
        if expr == "" then
          return
        end

        local string_expr = string.format("string(%s)", expr)
        dapui.elements.watches.add(string_expr)
        dap.repl.open()
        dap.repl.execute(string_expr)
      end

      -- Debug keymaps
      vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
      vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Continue debugging" })
      vim.keymap.set("n", "<leader>dso", dap.step_over, { desc = "Step over" })
      vim.keymap.set("n", "<leader>dsi", dap.step_into, { desc = "Step into" })
      vim.keymap.set("n", "<leader>dsx", dap.step_out, { desc = "Step out" })
      vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Open REPL" })
      vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run last" })
      vim.keymap.set("n", "<leader>dB", watch_byte_string, { desc = "Watch byte slice as string" })

      -- Auto open/close DAP UI
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },
}
