return {
    {
        "olimorris/codecompanion.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
            "hrsh7th/nvim-cmp",
            "nvim-telescope/telescope.nvim",
            { "stevearc/dressing.nvim", opts = {} },
        },
        config = function()
            local adapters = require("codecompanion.adapters")

            local idealab = adapters.extend("openai_compatible", {
                env = {
                    url = "https://idealab.alibaba-inc.com/api/openai",
                    api_key = "de42fb25f3bdca6f0431f7bfa15f6549",
                    chat_url = "/v1/chat/completions",
                },
                schema = {
                    model = {
                        default = "glm-4.6",
                    },
                },
            })

            require("codecompanion").setup({
                strategies = {
                    chat = {
                        adapter = idealab,
                    },
                    inline = {
                        adapter = idealab,
                    },
                    cmd = {
                        adapter = idealab,
                    }
                },
                adapters = {
                    idealab = idealab,
                },
                opts = {
                    log_level = "DEBUG",
                    language = "Chinese",
                },
            })
        end,
    },
}
