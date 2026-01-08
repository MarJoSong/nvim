return {
  {
    "Civitasv/cmake-tools.nvim",
    opts = {
      cmake_dap_configuration = { -- 关键配置：关联 DAP
        name = "CMake Debug",
        type = "codelldb", -- 使用你安装好的 codelldb
        request = "launch",
        stopOnEntry = false,
        runInTerminal = true,
        setupCommands = {
          {
            text = "-enable-pretty-printing",
            description = "enable pretty printing",
            ignoreFailures = false,
          },
        },
      },
    },
  },
}
