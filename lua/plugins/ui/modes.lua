return {
    'mvllow/modes.nvim',
    tag = 'v0.2.0',
    config = function()
        local opts = {
            -- Set opacity for cursorline and number background
            line_opacity = 0.52,

            -- Enable cursor highlights
            set_cursor = true,

            -- Enable cursorline initially, and disable cursorline for inactive windows
            -- or ignored filetypes
            set_cursorline = true,

            -- Enable line number highlights to match cursorline
            set_number = true,

            -- Disable modes highlights in specified filetypes
            -- Please PR commonly ignored filetypes
            ignore_filetypes = { 'NeoTree' }
        }
        if vim.o.background == "light" then
            opts.colors = {
                bg = "",
                copy = "#fcc959",
                delete = "#c75c6a",
                insert = "#78cce5", -- "#32fa8a", -- "#78ccc5",
                visual = "#9745be",
            }
        else
            opts.colors = {
                bg = "", -- Optional bg param, defaults to Normal hl group
                copy = "#fcc959",
                delete = "#ff6c9a",
                insert = "#60a0b0", -- "#32fa8a", -- "#78ccc5",
                visual = "#faafff",
            }
        end

        require('modes').setup(opts)
    end
}
