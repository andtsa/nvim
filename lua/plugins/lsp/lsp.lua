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
        -- only ask mason for servers whose toolchain is present, so a fresh
        -- machine without node or R doesn't spam install errors
        local has = function(bin) return vim.fn.executable(bin) == 1 end
        local ensure = { "lua_ls", "clangd" }
        if has("npm") then vim.list_extend(ensure, { "jsonls", "pyright" }) end
        if has("R") then table.insert(ensure, "r_language_server") end

        mason_lspconfig.setup({
            ensure_installed = ensure,
            automatic_installation = true,
            automatic_enable = false, -- disable deprecated vim.lsp.enable() calls
        })

        -- 3) Load lspconfig and capabilities
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- 4) Special-case jdtls
        vim.lsp.config["jdtls"] = {
            capabilities = capabilities,
        }
        if has("jdtls") then vim.lsp.enable("jdtls") end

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
        if has("R") then vim.lsp.enable("r_language_server") end

        vim.lsp.enable("pyright")

        -- not installed by mason; only enabled if already on PATH
        if has("texlab") then vim.lsp.enable("texlab") end

        -- clangd is pinned to a fixed binary rather than mason's, so that the CERN
        -- FESA projects -- which depend on a hand-generated compile_commands.json --
        -- do not break when mason updates clangd underneath them.
        local pinned_clangd = vim.fn.expand("~/.local/opt/clangd/bin/clangd")
        vim.lsp.config["clangd"] = {
            capabilities = capabilities,
            cmd = {
                vim.uv.fs_stat(pinned_clangd) and pinned_clangd or "clangd",
                "--background-index",
                "--clang-tidy=false",
                "--header-insertion=never",
                "--completion-style=detailed",
                "--pch-storage=memory",
            },
            -- The LspAttach autocmd below formats on save for any server advertising
            -- documentFormattingProvider. clangd always advertises it, and falls back
            -- to LLVM style when the project has no .clang-format -- which would
            -- silently reformat entire files in projects that do not use clang-format,
            -- such as the CERN QPS/FESA repos. Only offer formatting where the project
            -- has opted in by committing a .clang-format.
            on_attach = function(client, bufnr)
                local found = vim.fs.find(".clang-format", {
                    upward = true,
                    path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
                })
                if #found == 0 then
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end
            end,
        }
        vim.lsp.enable("clangd")

        -- sand: own language, LSP built from a local checkout ($SAND_DIR, default ~/proj/sand)
        local sand_lsp = vim.fn.expand(vim.env.SAND_DIR or "~/proj/sand") .. "/target/debug/sand-lsp"
        if has(sand_lsp) then
            vim.lsp.config["sand"] = {
                cmd = { sand_lsp },
                filetypes = { "sand" },
                root_markers = { "sand.toml" },
            }
            vim.lsp.enable("sand")
        end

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
