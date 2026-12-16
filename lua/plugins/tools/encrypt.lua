return {
    'kurotych/ccryptor.nvim',
    config = function()
        require("ccryptor").setup({
            dir_path = vim.fn.expand("~/.sec/")
        })
    end
}
