return {
  {
    "folke/tokyonight.nvim",
    opts = {
      -- 在主题高亮组加载时进行拦截和修改
      on_highlights = function(hl, c)
        hl.WinSeparator = {
          fg = "#565f89", -- 你也可以使用主题变量，比如 c.border_highlight
          bold = true,
        }
      end,
    },
  },
}
