-- all somewhat specific settings

-- language-specific configs
doallin("src/settings/lang")

-- plugin specific configs
doallin("src/settings/plugin")

-- more lsp settings
require("src.settings.lsp")


-- auto-commands, short documentation for easy access

-- vim.api.nvim_create_autocmd({event}, {*opts})
--
-- {event}: (string or array) events that will trigger the handler
--      * BufEnter: after entering a buffer
--      * CmdlineLeave: before leaving the command-line
--      * See all available events with :h autocmd-events.
--
-- {opts}: options
--      * pattern (string or array): pattern to match
--      * callback (function or string): Lua function called when the event is triggered
--      * See all available options with :h nvim_create_autocmd.
--
-- example:
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*.lua",
    callback = function()
        vim.lsp.buf.format()
    end,
})

-- start in the directory nvim was launched from (undoes the neovide `cd ~`
-- when launched from a shell). $PWD is unset when launched from a GUI.
if vim.env.PWD and vim.fn.isdirectory(vim.env.PWD) == 1 then
    vim.api.nvim_set_current_dir(vim.env.PWD)
end
