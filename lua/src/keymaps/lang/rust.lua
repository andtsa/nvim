-- rust.lua -------------------------------------------------

vim.keymap.set(
    "n",
    "<leader>ra",
    function()
        vim.cmd.RustLsp("codeAction") -- supports rust-analyzer's grouping
        -- or vim.lsp.buf.codeAction() if you don't want grouping.
    end,
    { silent = false, unique = true, noremap = true, desc = "see (rust) code actions at cursor" }
)

vim.keymap.set(
    { "n", "v" },
    "<leader>rj",
    function()
        vim.cmd.RustLsp("joinLines")
    end,
    { silent = false, unique = true, noremap = true, desc = "Join current line(s)" }
)
