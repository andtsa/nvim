-- highlighting behaviours


vim.cmd([[
    highlight! link NeoTreeDirectoryIcon NvimTreeFolderIcon
]])

-- detect rust todo macros and highlight them
vim.cmd("hi todo_macro ctermbg=128 guibg=#8000a7")
vim.cmd("autocmd BufWinEnter *.rs call matchadd('todo_macro', '^.*todo!().*$')")

local function transparent_floats()
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
end

vim.api.nvim_create_autocmd("ColorScheme", { callback = transparent_floats })

-- apply once for the theme already set before this file loaded (see init.lua order)
transparent_floats()
