-- andreas' neovim configuration
-- 23 september 2024

-- main entrypoint: here

-- load lua utilities
require("util")

-- load core configurations
require("core")

-- load lazy.nvim
require("core.lazy")

-- set colourscheme based on time of day (configure in lua/core/theme_schedule.lua)
require("core.theme_schedule").apply()

-- run all own code after plugins are loaded
require("src")
