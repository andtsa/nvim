-- coq.lua
-- -------------------------------

-- "q" is the coq leader
vim.keymap.set("n", "qf", "<cmd>VsCoq stepForward<CR>",
    { unique = true, silent = false, desc = "coq stepForward" })
vim.keymap.set("n", "q<Down>", "<cmd>VsCoq stepForward<CR>",
    { unique = true, silent = false, desc = "coq stepForward" })
vim.keymap.set("n", "q<Right>", "<cmd>VsCoq stepForward<CR>",
    { unique = true, silent = false, desc = "coq stepForward" })

vim.keymap.set("n", "qb", "<cmd>VsCoq stepBackward<CR>",
    { unique = true, silent = false, desc = "coq stepBackward" })
vim.keymap.set("n", "q<Up>", "<cmd>VsCoq stepBackward<CR>",
    { unique = true, silent = false, desc = "coq stepBackward" })
vim.keymap.set("n", "q<Left>", "<cmd>VsCoq stepBackward<CR>",
    { unique = true, silent = false, desc = "coq stepBackward" })


vim.keymap.set("n", "qe", "<cmd>VsCoq interpretToEnd<CR>",
    { unique = true, silent = false, desc = "coq interpretToEnd" })
vim.keymap.set("n", "qp", "<cmd>VsCoq interpretToPoint<CR>",
    { unique = true, silent = false, desc = "coq interpretToPoint" })

vim.keymap.set("n", "qr", "<cmd>VsCoq resetCoq<CR>",
    { unique = true, silent = false, desc = "reset coq" })
