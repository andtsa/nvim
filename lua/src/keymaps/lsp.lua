-- lsp-related keymaps

vim.keymap.set("n", "<leader>lf", function()
    vim.lsp.buf.format()
end, { unique = true, desc = "lsp format" })

vim.keymap.set("n", "<leader>l", function()
    vim.lsp.buf.format()
end, { unique = true, desc = "lsp format" })

vim.keymap.set("n", "<leader>R", function()
    vim.lsp.buf.references()
end, { unique = true, desc = "usages of symbol under cursor" })

vim.keymap.set("n", "<leader>rv", vim.lsp.buf.rename,
    { noremap = true, unique = true, silent = false, desc = "rename variable" })


-- open lsp documentation
vim.keymap.set(
    "n",
    "<Tab>",
    function() vim.lsp.buf.hover({ border = "rounded" }) end,
    { unique = true, noremap = true, desc = "view hover action" }
)

vim.keymap.set("n", "<C-p>", "<C-i>", { noremap = true, desc = "jumplist forward" })
