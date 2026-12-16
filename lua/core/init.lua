-- require all of core

-- editor vim.opt(s)
require("core.options")

-- tolerate a `.editorconfig` directory above the file (CERN TN /nfs)
require("core.editorconfig")

if vim.g.neovide then
    require("core.extras.neovide")
end

-- keymap configs
require("core.keymaps")
