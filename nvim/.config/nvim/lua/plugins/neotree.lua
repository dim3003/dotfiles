return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
    },

    config = function()
        require("neo-tree").setup({
            close_if_last_window = true,

            filesystem = {
                filtered_items = {
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },

                follow_current_file = {
                    enabled = true,
                },

                window = {
                    mappings = {
                        ["<space>"] = "none",
                    },
                },
            },

            window = {
                width = 30,
                mappings = {
                    ["<cr>"] = "open",
                    ["l"] = "open",
                    ["h"] = "close_node",
                    ["q"] = "close_window",
                },
            },
        })

        vim.api.nvim_create_autocmd("VimEnter", {
            callback = function()
                if vim.fn.argc() == 0 then
                    vim.cmd("Neotree show")
                end
            end,
        })
    end,
}
