-- sand: own language. The grammar lives in a local checkout ($SAND_DIR,
-- default ~/proj/sand); everything here is a no-op if that isn't present.
local sand_dir = vim.fn.expand(vim.env.SAND_DIR or "~/proj/sand") .. "/"
if vim.fn.isdirectory(sand_dir .. "treesitter") == 0 then
    return
end
local queries = vim.fn.stdpath("config") .. "/queries/sand/"

-- register filetype -> language
vim.treesitter.language.register('sand', { 'sand' })

local function register_parser()
    require('nvim-treesitter.parsers').sand = {
        install_info = {
            path = sand_dir,
            location = 'treesitter',  -- parser is in a subdirectory of the repo
            generate = false,         -- repo ships a pre-generated src/parser.c
            generate_from_json = false,
            queries = queries,        -- also install queries from this directory
        },
    }
end

-- register parser source so :TSInstall / TSUpdate work
register_parser()


vim.api.nvim_create_autocmd({ "FileType" }, {
    pattern = "sand",
    callback = function()
        -- parser may not be built yet (:TSInstall sand)
        if not pcall(vim.treesitter.start) then return end

        -- treesitter-based indentation (reads queries/sand/indents.scm).
        -- On nvim-treesitter `main` this is opt-in per buffer; it is NOT enabled
        -- by vim.treesitter.start() (which only sets up highlighting).
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

        -- vim.lsp.start({
        --     name = "sand",
        --     root_dir = vim.fn.getcwd(),
        -- })
    end
})

vim.api.nvim_create_autocmd('User', {
    pattern = 'TSUpdate',
    callback = register_parser,
})
