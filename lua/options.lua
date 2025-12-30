vim.g.autoformat = false
vim.opt.wrap = true
vim.o.timeoutlen = 1000 -- 给自己留出一秒钟的反应时间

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
