# Documentation for this neovim configuration
TODO


https://deepwiki.com/nvim-telescope/telescope.nvim/2.1-picker-system


## Keymaps


# wishlist

- how to view all project diagnostics in one buffer
- a doc on how to use all lsp features (maybe remap the keymaps to be more intuitive)
    - go to definition
    - view all usages
    - when repeatedly stepping into sth (like go to definition), how to go forward/backward through the files
    - how to view file outline
- fix: `:` command completions 
    - quite barren now, some doc string per command would be nice,
    - also completions without me typing anything
    - improve performance (editor slows down when completion window open)
- a quick way to look through and open recent projects (`cd` into directory)
- a way to open a file for editing from anywhere on my device:
    - open at '~' by default
    - does not recursively scan directories (depth 1, maybe higher depth if current directory is small)
    - will open selected file in the current buffer, will not change cwd (identical functionality to :e)
    - would be nice: if instead of pressing 'enter' to open the file, i press some other key, it will open in a vsplit or hsplit
- a way to check what command is mapped to a specific key combination
- a way to check what key combination is mapped to a specific command
- a way to see all available commands/actions for my current context, and be able to search through them
- ...

- git history of file
