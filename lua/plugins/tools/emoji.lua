return {
    "allaman/emoji.nvim",
    dependencies = { "ibhagwan/fzf-lua" },
    opts = { enable_cmp_integration = false },
    keys = {
        { "<leader>fe", "<cmd>Emoji<cr>", desc = "Insert emoji" },
    },
}
