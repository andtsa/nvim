-- nvim/lua/plugins/init.lua
-- load plugins that don't really require their own config

return {
    "nvim-lua/plenary.nvim", -- concurrent lua, for other plugins
    -- {
    --     "mfussenegger/nvim-dap",
    --     event = "BufReadPre"
    -- },
    -- "dstein64/vim-startuptime",
    -- {
    --     "chrisgrieser/nvim-lsp-endhints",
    --     event = "LspAttach",
    --     opts = {}, -- required, even if empty
    -- },

    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        keys = {
            {
                "|",
                function()
                    Snacks.explorer({
                        -- centred float: tree on the left, preview on the right
                        layout = { preset = "default", preview = true },
                        auto_close = true,       -- close when focus leaves the float
                        jump = { close = true }, -- close after opening a file
                    })
                end,
                desc = "Floating file explorer (snacks)",
            },
        },
        ---@type snacks.Config
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
            bigfile = { enabled = true },
            dashboard = { enabled = false },
            explorer = { enabled = false },
            indent = { enabled = true },
            input = { enabled = true },
            picker = { enabled = true },
            notifier = { enabled = true },
            quickfile = { enabled = true },
            rename = { enabled = true },
            scope = { enabled = true },
            scroll = { enabled = true },
            statuscolumn = { enabled = true },
            words = { enabled = true },
        },
    }
}
