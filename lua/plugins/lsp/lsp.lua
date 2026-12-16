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
        -- offline: use only what is already installed (no registry refresh)
        local offline = require("core.host").offline
        local ensure = {}
        if not offline then
            ensure = { "lua_ls", "clangd" }
            if has("npm") then vim.list_extend(ensure, { "jsonls", "pyright" }) end
            if has("R") then table.insert(ensure, "r_language_server") end
        end

        mason_lspconfig.setup({
            ensure_installed = ensure,
            automatic_installation = not offline,
            automatic_enable = false, -- disable deprecated vim.lsp.enable() calls
        })

        -- 3) Load lspconfig and capabilities
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- The LspAttach autocmd below formats on save for any server advertising
        -- documentFormattingProvider. Formatters with a built-in default style
        -- (clangd: LLVM, ruff: black-like) would silently reformat whole files in
        -- projects that don't use them -- such as the CERN QPS/FESA repos. This
        -- on_attach only keeps formatting where `opted_in(dir)` finds the project's
        -- own formatter config.
        local function format_only_if(opted_in)
            return function(client, bufnr)
                local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
                if not opted_in(dir) then
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end
            end
        end
        local function has_file(names)
            return function(dir)
                return #vim.fs.find(names, { upward = true, path = dir }) > 0
            end
        end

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

        -- python: pyright needs node at runtime. Without it (e.g. CERN TN VMs) fall
        -- back to ruff, a single static binary (lint + format, no type checking).
        if has("node") then
            vim.lsp.enable("pyright")
        elseif has("ruff") then
            vim.lsp.config["ruff"] = {
                on_attach = format_only_if(function(dir)
                    if has_file({ "ruff.toml", ".ruff.toml" })(dir) then return true end
                    local pyproject = vim.fs.find("pyproject.toml", { upward = true, path = dir })[1]
                    if not pyproject then return false end
                    local f = io.open(pyproject)
                    local text = f and f:read("*a") or ""
                    if f then f:close() end
                    return text:find("[tool.ruff", 1, true) ~= nil
                end),
            }
            vim.lsp.enable("ruff")
        end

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
            -- only format where the project committed a .clang-format (see above)
            on_attach = format_only_if(has_file({ ".clang-format" })),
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
