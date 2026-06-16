-- lsp commands

vim.api.nvim_create_user_command("LspInfo", "checkhealth vim.lsp", {
    desc = "Show LSP Info",
})

vim.api.nvim_create_user_command("LspLog", function(_)
    local state_path = vim.fn.stdpath("state")
    local log_path = vim.fs.joinpath(state_path, "lsp.log")

    vim.cmd(string.format("edit %s", log_path))
end, {
    desc = "Show LSP log",
})

vim.api.nvim_create_user_command("LspRestart", "lsp restart", {
    desc = "Restart LSP",
})


-- todo:
-- - ensure they're still applicable
-- - turn these into commands
--
-- -- cmp.lua --------------------------------------------------
-- -- Function to enable completions
-- vim.keymap.set("n", "<leader>cme", function()
--     vim.o.completeopt = "menuone,noinsert,noselect"
--     vim.cmd('echo "Completions enabled"')
-- end, { noremap = true, silent = false, unique = true, desc = "enable completions" })
--
-- -- Function to disable completions
-- vim.keymap.set("n", "<leader>cmx", function()
--     vim.o.completeopt = "menuone,noselect"
--     vim.cmd('echo "Completions disabled"')
-- end, { noremap = true, silent = false, unique = true, desc = "disable completions" })
