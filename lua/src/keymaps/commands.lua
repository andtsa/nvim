-- keymaps for own commands

vim.keymap.set("n", "<leader>rr", ":RunFile<CR>", {
    unique = true,
    noremap = true,
    desc = "run current file interactively"
})
