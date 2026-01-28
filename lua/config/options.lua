-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.autoformat = false
vim.o.timeoutlen = 500 -- 半秒钟的反应时间
vim.opt.autowrite = true -- 失去焦点或离开式时自动保存
vim.opt.wrap = true -- 自动换行

vim.opt.expandtab = true
vim.opt.shiftwidth = 4 -- 每一级缩进的空格数
vim.opt.tabstop = 4 -- 一个 Tab 字符显示的宽度
vim.opt.softtabstop = 4 -- 插入模式下按 Tab 键实际输入的空格数

-- 开启列表模式
vim.opt.list = true
-- 自定义不同符号的显示样式
vim.opt.listchars = {
    tab = ">-", -- Tab 显示为一条竖线加空格
    trail = "•", -- 行尾多余的空格显示为一个小点
    nbsp = "␣", -- 不换行空格
    extends = "»", -- 当行太长超出屏幕时，末尾显示的符号
    precedes = "«", -- 当行太长超出屏幕时，开头显示的符号
}

-- 启用系统剪贴板同步到 Neovim 的 unnamedplus 寄存器
vim.opt.clipboard = "unnamedplus"
-- 在 Neovim 0.10+ 中，默认就会尝试使用 OSC 52
-- 但为了确保在 tmux 等复杂环境下 100% 成功，我们可以显式定义它
if vim.env.SSH_TTY or vim.env.TMUX then
    vim.g.clipboard = {
        name = "OSC 52",
        copy = {
            ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
            ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
        },
        paste = {
            ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
            ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
        },
    }
end
