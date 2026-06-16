-- keyboard mapping options

vim.g.mapleader = "`"

-- Documentation
-----------------------------------------------------------------------------------
-- vim.keymap.set(
--     "n", -- the mode for the shortcut to exist in,
--          --     "n":normal,
--          --     "i":insert,
--          --     "x":visual,
--          --     "s":select,
--          --     "v":either visual or select,
--          --     "c":command line mode (ie when typing with `:`),
--          --     "t":terminal mode, in the `:terminal`,
--          --     "":empty string is all modes.
--          -- You can specify multiple modes using a table {"n", "i"}.
--     shortcut: "", -- the shortcut u wanna map to something
--     target: "", -- the thing u wanna do when the shortcut happens
--     {
--         noremap = false, -- recursively evaluate shortcuts in `target`
--         silet = false, -- hide any feedback in the bottom bar
--         expr = false, -- evaluate the target as a vim expression
--         buffer = 0, -- the buffer to run the command in (default: not set = global)
--         nowait = false, -- execute the shortcut the moment its seen, even if more keystrokes would have triggered a different command
--         unique = false -- ensure the mapping doesn"t overwrite an existing one
--     }
-- )
