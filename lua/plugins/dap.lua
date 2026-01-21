return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "Civitasv/cmake-tools.nvim", -- 确保依赖 cmake-tools
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- 配置 LLDB (针对 GCC 编译)
      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
          args = { "--port", "${port}" },
        },
      }

      -- 重点：这里的配置将由 cmake-tools 触发，但你可以手动定义模板
      dap.configurations.cpp = {
        {
          name = "CMake Debug",
          type = "codelldb",
          request = "launch",
          -- 使用 cmake-tools 提供的变量
          program = function()
            local cmake = require("cmake-tools")
            local target = cmake.get_launch_target_path()
            if target then
              return target
            else
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = true, -- 关键：防止直接崩溃，先停在入口
          setupCommands = {
             {
               text = "-enable-pretty-printing",
               description = "enable pretty printing",
               ignoreFailures = false
             },
          },
        },
      }
      dap.configurations.c = dap.configurations.cpp

      -- 布局还原逻辑：解决侧边栏变宽问题
      local function restore_layout()
        dapui.close()
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-w>=", true, false, true), "n", false)
      end

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.after.event_terminated["dapui_config"] = restore_layout
      dap.listeners.after.event_exited["dapui_config"] = restore_layout
      dap.listeners.after.disconnect["dapui_config"] = restore_layout
    end,
  },
}
