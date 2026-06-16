-- highlighting behaviours


vim.cmd([[
    highlight! link NeoTreeDirectoryIcon NvimTreeFolderIcon
]])



-- detect rust todo macros and highlight them
vim.cmd("hi todo_macro ctermbg=128 guibg=#8000a7")
vim.cmd("autocmd BufWinEnter *.rs call matchadd('todo_macro', '^.*todo!().*$')")
