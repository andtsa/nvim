vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        vim.cmd("ColorizerAttachToBuffer")
    end
})
