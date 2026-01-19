return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("lualine").setup({
            options = {
                icons_enabled = true,
                theme = "auto",
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
                disabled_filetypes = {
                    statusline = {},
                    winbar = {},
                },
                ignore_focus = {},
                always_divide_middle = true,
                globalstatus = false,
                refresh = {
                    statusline = 1000,
                    tabline = 1000,
                    winbar = 1000,
                },
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff", "diagnostics" },
                lualine_c = {
                    -- CMake 构建类型
                    {
                        function()
                            local ok, cmake = pcall(require, "cmake-tools")
                            if not ok then
                                return ""
                            end
                            if not cmake.is_cmake_project() then
                                return ""
                            end
                            local build_type = cmake.get_build_type()
                            return build_type and string.upper(build_type) or ""
                        end,
                        color = { fg = "#ffffff", bg = "#569cd6", gui = "bold" },
                        padding = { left = 1, right = 1 },
                    },
                    -- CMake 构建目标
                    {
                        function()
                            local ok, cmake = pcall(require, "cmake-tools")
                            if not ok then
                                return ""
                            end
                            if not cmake.is_cmake_project() then
                                return ""
                            end
                            local build_target = cmake.get_build_target()
                            if build_target then
                                if type(build_target) == "table" then
                                    return table.concat(build_target, ",")
                                else
                                    return build_target
                                end
                            end
                            return ""
                        end,
                        color = { fg = "#ffffff", bg = "#4ec9b0", gui = "bold" },
                        padding = { left = 1, right = 1 },
                    },
                    "filename",
                },
                lualine_x = { "encoding", "fileformat", "filetype" },
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { "filename" },
                lualine_x = { "location" },
                lualine_y = {},
                lualine_z = {},
            },
            tabline = {},
            winbar = {},
            inactive_winbar = {},
            extensions = {},
        })
    end,
}
