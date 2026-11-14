return {
    "yetone/avante.nvim",
    event = "VeryLazy",
    build = "make",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
        "ColinKennedy/mega.cmdparse",
        "ColinKennedy/mega.logging",
    },
    opts = {
        provider = "mistral",
        providers = {
            mistral = {
                __inherited_from = "openai",
                api_key_name = "MISTRAL_API_KEY",
                endpoint = "https://api.mistral.ai/v1/",
                model = "codestral-latest", -- or mistral-large-latest
                extra_request_body = {
                    max_tokens = 4096,
                },
            },
        },
    },
    keys = {
        { "<leader>aa", "<cmd>AvanteAsk<cr>",  desc = "Avante Ask" },
        { "<leader>ae", "<cmd>AvanteEdit<cr>", desc = "Avante Edit" },
    },
}
