return {
    "Civitasv/cmake-tools.nvim",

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
    config = function()
        local cpu_count = #vim.uv.cpu_info()
        local jobs = math.max(1, cpu_count - 2)

        require("cmake-tools").setup({
            cmake_build_directory = function()
                local cmake = require("cmake-tools")
                local success, type = pcall(cmake.get_build_type)
                local build_type = (success and type) or "Debug"
                return "cmake-build-" .. string.lower(build_type)
            end,
            cmake_build_options = { "-j" .. tostring(jobs) },
            cmake_dap_configuration = { -- debug settings for cmake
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
                        ignoreFailures = false
                    },
                },
            },
        })
    end,
}
