-- require all of core

-- editor vim.opt(s)
require("core.options")

if vim.g.neovide then
    require("core.extras.neovide")
end

-- keymap configs
require("core.keymaps")
