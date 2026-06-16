-- lua/src/init.lua
-- all own code and functionality

-- highlighting
require("src.highlights")

-- custom commands
require("src.commands")

-- autocmds and other settings
require("src.settings")

-- lastly, run keymap code
-- so it can access all previously defined functions
require("src.keymaps")
