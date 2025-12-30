return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- 禁用 neocmake，因为它正在报错且与 cmake-language-server 重复
        neocmake = {
          enabled = false,
        },
      },
    },
  },
}
