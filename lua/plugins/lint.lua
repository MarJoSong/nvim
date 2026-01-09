return {
    "mfussenegger/nvim-lint",
    opts = {
        -- 告诉 nvim-lint 哪些文件类型使用 cpplint
        linters_by_ft = {
            cpp = { "cpplint" },
            cuda = { "cpplint" },
            python = { "ruff" },
        },
        -- 修改 cpplint 的默认行为
        linters = {
            cpplint = {
                args = {
                    "--linelength=120",              -- 设置长度为 120
                    "--filter=-whitespace/braces", -- 过滤掉大括号空格/换行的检查
                    "--filter=-whitespace,-runtime/indentation_width", -- 彻底禁用所有格式相关的检查分类
                    -- "--filter=-whitespace/line_length", -- 禁用行长检查
                },
            },
            cmakelint = {
                args = {
                    "--linelength=120",
                }
            },
        },
    },
}
