return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters = {
                clang_format = {
                    -- 使用 prepend_args 将参数传递给 clang-format 命令
                    prepend_args = {
                        "--style={BasedOnStyle: Microsoft, AccessModifierOffset: -4}",
                    },
                },
            },
        },
    },
}
