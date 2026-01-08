return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                clangd = {
                    -- 禁用 clangd 的格式化能力
                    capabilities = {
                        documentFormattingProvider = false,
                        documentRangeFormattingProvider = false,
                    },
                    -- 禁用 neocmake，因为它正在报错且与 cmake-language-server 重复
                    neocmake = {
                        enabled = false,
                    },
                },
            },
        },
    },
}
