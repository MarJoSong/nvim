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
