-- require all of core

-- editor vim.opt(s)
require("core.options")

-- neovide-only configs
if vim.g.neovide then
    require("core.extras.neovide")
end

-- keymap configs
require("core.keymaps")

-- auto detect if theme is light
require("core.extras.alacritty")
