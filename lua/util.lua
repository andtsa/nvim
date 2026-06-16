-- utility functions for the rest of the config

doallin = function(dir)
    dir = dir:gsub('/$', '') -- strip trailing slash if present
    local module_prefix = dir:gsub('/', '.')
    local keymap_dir = vim.fn.stdpath('config') .. '/lua/' .. dir
    for _, file in ipairs(vim.fn.readdir(keymap_dir)) do
        local modname = file:match('^(.+)%.lua$')
        if modname and modname ~= 'init' then
            require(module_prefix .. '.' .. modname)
        end
    end
end
