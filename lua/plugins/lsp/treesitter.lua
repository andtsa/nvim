-- nvim-treesitter `main` branch. Unlike the old `master` branch it has no
-- `ensure_installed`, `auto_install`, `highlight` or `indent` options: parsers
-- are installed with require("nvim-treesitter").install() and highlighting is
-- started per buffer with vim.treesitter.start(). It must not be lazy-loaded.
--
-- Parsers are compiled with the `tree-sitter` CLI and a C compiler into
-- stdpath("data")/site/parser. Offline machines (CERN TN) can't build them:
-- build them on a machine with the same OS and data dir (lxplus, via AFS), see
-- README "Offline machines".

local languages = {
    -- daily use
    "rust", "python", "c", "cpp", "lua", "markdown", "markdown_inline",
    "toml", "yaml", "json", "xml", "bash", "fish", "vim", "vimdoc", "query",
    -- render-markdown / snacks (html blocks, LaTeX math, regex in pickers)
    "html", "latex", "regex",
    -- from the previous list
    "javascript", "typescript", "tsx", "css", "dockerfile", "gitignore",
    "svelte", "haskell", "r", "rnoweb",
}

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
        "windwp/nvim-ts-autotag",
        "JoosepAlviste/nvim-ts-context-commentstring",
    },
    config = function()
        local ts = require("nvim-treesitter")
        ts.setup({})

        -- the CLI from PATH, or from mason (`:MasonInstall tree-sitter-cli`),
        -- whose bin dir mason itself only adds to PATH later
        local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
        if vim.fn.executable("tree-sitter") == 0 and vim.uv.fs_stat(mason_bin .. "/tree-sitter") then
            vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
        end

        local function install_missing(wait)
            -- by parser file: the queries dir alone doesn't make a language work
            local installed = ts.get_installed("parsers")
            local missing = vim.tbl_filter(function(lang)
                return not vim.list_contains(installed, lang)
            end, languages)
            if #missing == 0 then return end
            -- a CLI built for a newer glibc (mason's, on EL9) exists but can't
            -- run: say so once instead of failing for every parser
            local ok, res = pcall(function()
                return vim.system({ "tree-sitter", "--version" }, { text = true }):wait(5000)
            end)
            if not ok or res.code ~= 0 then
                local msg = "tree-sitter CLI does not run, parsers not installed:\n"
                    .. (ok and (res.stderr or "") or tostring(res))
                if wait then io.stderr:write(msg .. "\n") else vim.notify(msg, vim.log.levels.WARN) end
                return
            end
            -- force: install() itself would skip languages that have queries
            local task = ts.install(missing, { force = true })
            if wait then task:wait(30 * 60 * 1000) end
        end

        -- for provisioning: nvim --headless +TSInstallMissing +qa
        vim.api.nvim_create_user_command("TSInstallMissing", function()
            install_missing(#vim.api.nvim_list_uis() == 0)
        end, { desc = "Install the parsers listed in plugins/lsp/treesitter.lua" })

        -- in the background on startup; never offline or without the CLI,
        -- where it could only fail, and not headless (where TSInstallMissing
        -- would race it)
        local headless = vim.list_contains(vim.v.argv, "--headless")
        if not headless and not require("core.host").offline and vim.fn.executable("tree-sitter") == 1 then
            install_missing(false)
        end

        -- highlight every buffer whose language has a parser; others keep
        -- Vim's regex syntax. (Treesitter indentation is deliberately not
        -- enabled; sand turns it on for itself in src/settings/lang/sand.lua.)
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
