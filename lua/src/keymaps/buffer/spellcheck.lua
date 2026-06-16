-- spellcheck
vim.keymap.set(
    "n",
    "<leader>sc",
    "<cmd>setlocal spell spelllang=en_gb<CR>",
    { noremap = true, unique = true, desc = "enable spellchecking" }
)

-- vim.keymap.set(
--     "n",
--     "<leader>==",
--     "z=",
--     { noremap = true, unique = true, desc = "same as z=" }
-- )

-- `- is taken by yazi apparently
-- vim.keymap.set(
--     "n",
--     "<leader>-",
--     "z=1",
--     { unique = true, noremap = true, desc = "get 1st spelling suggestion" }
-- )
