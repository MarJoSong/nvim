return {
    {
        "stevearc/conform.nvim",
        opts = {
            log_level = vim.log.levels.TRACE, -- 开启追踪模式
            formatters_by_ft = {
                -- 明确指定 cpp 和 c 使用 clang-format
                cpp = { "clang-format" },
                c = { "clang-format" },
            },
            -- 关键配置：禁用 lsp_fallback
            default_format_opts = {
                lsp_fallback = false,
            },
            formatters = {
                clang_format = {
                    -- 使用函数形式可以确保参数被准确追加
                    prepend_args = function()
                        return {
                            "--style",
                            "{BasedOnStyle: Microsoft, AccessModifierOffset: -4, ColumnLimit: 120, IndentWidth: 4, PackConstructorInitializers: BinPack}"
                        }
                    end,
                },
            },
        },
    },
}
