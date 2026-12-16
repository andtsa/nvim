-- nvim/lua/lazy.nvim
-- install lazy.nvim

local host = require("core.host")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
   if host.offline then
      vim.notify("lazy.nvim is not installed and this machine is offline; "
         .. "starting without plugins (see README, \"Offline machines\")", vim.log.levels.WARN)
      return false
   end
   vim.fn.system({
      "git",
      "clone",
      "--filter=blob:none",
      "https://github.com/folke/lazy.nvim.git",
      "--branch=stable", -- latest stable release
      lazypath,
   })
end
vim.opt.rtp:prepend(lazypath)

-- load plugins from each lua file in nvim/lua/plugins/**/*.lua
local function get_plugin_specs()
    local specs = { { import = "plugins" } }
    local plugin_dir = vim.fn.stdpath("config") .. "/lua/plugins/"
    for _, entry in ipairs(vim.fn.readdir(plugin_dir)) do
        if vim.fn.isdirectory(plugin_dir .. entry) == 1 then
            table.insert(specs, { import = "plugins." .. entry })
        end
    end
    return specs
end

require("lazy").setup(get_plugin_specs(), {
    change_detection = { notify = true },
    -- offline: never try to clone missing plugins or fetch luarocks/hererocks
    install = { missing = not host.offline },
    rocks = { enabled = not host.offline },
})

return true
