-- andreas' neovim configuration
-- 23 september 2024

-- main entrypoint: here

-- machine facts (offline? network home?); must run first, it may move XDG paths
require("core.host")

-- load lua utilities
require("util")

-- load core configurations
require("core")

-- load lazy.nvim; false when plugins are unavailable (offline, never bundled)
if not require("core.lazy") then
    return -- plain nvim with core options and keymaps only
end

-- set colourscheme based on time of day (configure in lua/core/theme_schedule.lua)
require("core.theme_schedule").apply()

-- run all own code after plugins are loaded
require("src")
