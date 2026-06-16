-- register filetype -> language
vim.treesitter.language.register('sand', { 'sand' })

-- register parser source so :TSInstall / TSUpdate work
require('nvim-treesitter.parsers').sand = {
    install_info = {
        path = '/Users/andtsa/proj/sand/',
        location = 'treesitter',
        generate = false,
        generate_from_json = false,
        queries = '/Users/andtsa/.config/nvim/queries/sand/',
    },
}


vim.api.nvim_create_autocmd({ "FileType" }, {
    pattern = "sand",
    callback = function()
        vim.treesitter.start()

        -- treesitter-based indentation (reads queries/sand/indents.scm).
        -- On nvim-treesitter `main` this is opt-in per buffer; it is NOT enabled
        -- by vim.treesitter.start() (which only sets up highlighting).
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

        -- vim.lsp.start({
        --     name = "sand",
        --     cmd = { "/Users/andtsa/proj/sand/target/debug/lsp" },
        --     root_dir = vim.fn.getcwd(),
        -- })
    end
})

vim.api.nvim_create_autocmd('User', {
    pattern = 'TSUpdate',
    callback = function()
        require('nvim-treesitter.parsers').sand = {
            install_info = {
                path = '/Users/andtsa/proj/sand/',
                -- revision = 'HEAD', -- commit hash for revision to check out; HEAD if missing
                -- optional entries:
                -- branch = 'develop', -- only needed if different from default branch
                location = 'treesitter',                              -- only needed if the parser is in subdirectory of a "monorepo"
                generate = false,                                     -- only needed if repo does not contain pre-generated `src/parser.c`
                generate_from_json = false,                           -- only needed if repo does not contain `src/grammar.json` either
                queries = '/Users/andtsa/.config/nvim/queries/sand/', -- also install queries from given directory
            },
        }
    end
})
