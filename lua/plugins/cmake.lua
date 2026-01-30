return {
    "Civitasv/cmake-tools.nvim",
    ft = { "c", "cpp", "objc", "objcpp", "cmake" }, -- 只有打开这些文件才加载
    cmd = { "CMakeGenerate", "CMakeBuild", "CMakeRun" }, -- 手动输入 CMake 相关的命令时，也会触发加载
    keys = {
        { "<leader>C", group = "CMake" },

        { "<leader>Cg", "<cmd>CMakeGenerate<cr>", desc = "Generate" },
        { "<leader>Cb", "<cmd>CMakeBuild<cr>", desc = "Build" },
        { "<leader>Cd", "<cmd>CMakeDebug<cr>", desc = "Debug" },
        { "<leader>Cr", "<cmd>CMakeRun<cr>", desc = "Run" },
        { "<leader>Cs", "<cmd>CMakeSettings<cr>", desc = "Settings" },
        { "<leader>Ct", "<cmd>CMakeTargetSettings<cr>", desc = "Target Settings" },

        { "<leader>CS", group = "Select" },
        { "<leader>CSl", "<cmd>CMakeSelectLaunchTarget<cr>", desc = "Select Launch Target" },
        { "<leader>CSt", "<cmd>CMakeSelectBuildType<cr>", desc = "Select Build Type" },
        { "<leader>CSt", "<cmd>CMakeSelectBuildType<cr>", desc = "Select Build Type" },
        { "<leader>CST", "<cmd>CMakeSelectBuildTarget<cr>", desc = "Select Build Target" },
    },
    -- 核心：将耗时逻辑封装在 opts 中，只有加载时才会计算
    opts = function()
        local cpu_count = #vim.uv.cpu_info()
        local jobs = math.max(1, cpu_count - 2)

        return {
            -- 使用占位符，不要在 setup 阶段运行 require("cmake-tools").get_build_type()
            cmake_build_directory = "cmake-build-${buildType}",
            cmake_build_options = { "-j" .. tostring(jobs) },
            -- 明确关闭自动触发逻辑，防止它在后台偷偷扫描
            cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
            cmake_soft_link_compile_commands = false,
            cmake_dap_configuration = {
                name = "cpp",
                type = "codelldb",
                request = "launch",
                stopOnEntry = true,
                runInTerminal = true,
                console = "integratedTerminal",
                cwd = "${workspaceFolder}",
                setupCommands = {
                    {
                        text = "-enable-pretty-printing",
                        description = "enable pretty printing",
                        ignoreFailures = false,
                    },
                },
            },
        }
    end,
    -- 只有当 ft 或 cmd 被触发时，这里的代码才会执行
    config = function(_, opts)
        require("cmake-tools").setup(opts)
    end,
}
