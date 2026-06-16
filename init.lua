-- andreas' neovim configuration
-- 23 september 2024

-- main entrypoint: here

-- load lua utilities
require("util")

-- load core configurations
require("core")

-- load lazy.nvim
require("core.lazy")

-- set colourcheme
vim.cmd("colorscheme cyberdream")

-- run all own code after plugins are loaded
require("src")
