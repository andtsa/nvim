-- alacritty terminal helpers

local M = {}

-- Returns true if alacritty.toml marks the terminal theme as light,
-- false if dark, nil if the config can't be read.
function M.is_light()
    local f = io.open(vim.fn.expand("~/.config/alacritty/alacritty.toml"), "r")
    if not f then return nil end
    local light = false
    for line in f:lines() do
        if line:match("#%s*THEME%s*=%s*LIGHT") then
            light = true
            break
        end
    end
    f:close()
    return light
end

return M
