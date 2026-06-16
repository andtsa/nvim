return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        { "folke/neodev.nvim", opts = {} },
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
    },
    config = function()
        -- 1) Bootstrap mason
        require("mason").setup()

        -- 2) Configure mason-lspconfig (install required servers)
        local mason_lspconfig = require("mason-lspconfig")
        mason_lspconfig.setup({
            ensure_installed = { "lua_ls", "jsonls", "pyright", "r_language_server", "clangd" },
            automatic_installation = true,
            automatic_enable = false, -- disable deprecated vim.lsp.enable() calls
        })

        -- 3) Load lspconfig and capabilities
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- 4) Special-case jdtls
        vim.lsp.config["jdtls"] = {
            capabilities = capabilities,
        }
        vim.lsp.enable("jdtls")

        -- 5) Lua language server + stylua formatting
        vim.lsp.config["lua_ls"] = {
            capabilities = capabilities,
            settings = {
                Lua = {
                    runtime = { version = "LuaJIT" },
                    diagnostics = { globals = { "vim" } },
                    workspace = { library = vim.api.nvim_get_runtime_file("", true) },
                    telemetry = { enable = false },
                },
            },
        }
        vim.lsp.enable("lua_ls")

        vim.lsp.config["r_language_server"] = {
            capabilities = capabilities,
            handlers = {
                ["textDocument/publishDiagnostics"] = function() end,
            },
        }
        vim.lsp.enable("r_language_server")

        vim.lsp.enable("pyright")

        vim.lsp.config["texlab"] = {}
        vim.lsp.enable("texlab")

        vim.lsp.config["clangd"] = {}
        vim.lsp.enable("clangd")

        vim.lsp.config["sand"] = {
            -- cmd = { "/Users/andtsa/proj/sand/lsp_wrapper.sh" },
            cmd = { "/Users/andtsa/proj/sand/target/debug/sand-lsp" },
            filetypes = { "sand" },
            root_markers = { "sand.toml" },
        }

        vim.lsp.enable("sand")

        -- format on save + inlay hints on attach
        local attach_grp = vim.api.nvim_create_augroup("UserLspAttach", { clear = true })
        vim.api.nvim_create_autocmd("LspAttach", {
            group    = attach_grp,
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                local bufnr  = args.buf

                if client.server_capabilities.documentFormattingProvider then
                    vim.api.nvim_create_autocmd("BufWritePre", {
                        group    = attach_grp,
                        buffer   = bufnr,
                        callback = function()
                            local ext = vim.fn.fnamemodify(args.file, ":e")
                            if ext ~= "qmd" and ext ~= "rs" and ext ~= "sand" then
                                vim.lsp.buf.format({ bufnr = bufnr })
                            end
                        end,
                    })
                end

                if client.server_capabilities.inlayHintProvider then
                    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                end
            end,
        })
    end,
}
