-- Coq Platform's app bundle on macOS, otherwise vscoqtop on PATH (opam, distro package)
local vscoqtop = "/Applications/Coq-Platform~8.20~2025.01.app/Contents/Resources/bin/vscoqtop"
if vim.fn.executable(vscoqtop) == 0 then vscoqtop = "vscoqtop" end

return {
    'tomtomjhj/vscoq.nvim',
    ft = 'coq',
    cond = vim.fn.executable(vscoqtop) == 1,
    dependencies = {
        'neovim/nvim-lspconfig',
        'whonore/Coqtail',
    },
    opts = {
        vscoq = {
            diagnostics = {
                full = true
            },
            goals = {
                messages = { full = true }
            },
            proof = {
                pointInterpretationMode = "NextCommand", -- include current sentence
                cursor = { sticky = false },
            },
            completion = {
                enable = true,
            },
        },
        lsp = {
            cmd = { vscoqtop },
            trace = "verbose"
        }
    }
}
