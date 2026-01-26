local common_args = {
    "--linelength=120",
}

-- 定义一个带参数的函数：合并通用参数和特定参数
local function extend_args(specific_args)
    -- 使用 nvim 内置函数合并两个列表
    -- vim.tbl_flatten (或者 vim.iter 在新版中) 可以把多个表展开合并
    return vim.iter({ common_args, specific_args }):flatten():totable()
end

return {
    "mfussenegger/nvim-lint",
    opts = {
        linters_by_ft = {
            cmake = { "cmakelint" },
            cpp = { "cpplint" },
            cuda = { "cpplint" },
            python = { "ruff" },
        },
        linters = {
            cpplint = {
                args = extend_args({
                    "--filter=-whitespace/braces", -- 过滤掉大括号空格/换行的检查
                    "--filter=-whitespace,-runtime/indentation_width", -- 彻底禁用所有格式相关的检查分类
                    -- "--filter=-whitespace/line_length", -- 禁用行长检查
                }),
            },
            cmakelint = {
                args = extend_args({
                }),
            },
        },
    },
}
