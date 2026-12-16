-- theme schedule
--
-- `variants` maps each theme to its light and dark counterparts. The terminal
-- uses these to pick a readable variant when its background doesn't match the
-- scheduled theme. Omit a side (light/dark) if the theme has no such variant.
-- Themes that are their own light *and* dark variant set `mode` explicitly,
-- so their background doesn't depend on table iteration order.
--
-- `schedule` lists one theme per time slot, applied from `from` until the next
-- entry's time (the last entry wraps past midnight). Neovide uses the scheduled
-- theme directly; the terminal swaps to the matching variant when needed.

local variants = {
    ["kanagawa-lotus"]   = { light = "kanagawa-lotus", dark = "kanagawa-wave" },
    ["kanagawa-dragon"]  = { light = "kanagawa-lotus", dark = "kanagawa-dragon" },
    ["kanagawa-wave"]    = { light = "kanagawa-lotus", dark = "kanagawa-wave" },
    ["cyberdream"]       = { light = "cyberdream-light", dark = "cyberdream" },
    ["cyberdream-light"] = { light = "cyberdream-light", dark = "cyberdream" },
    ["evening"]          = { light = "evergarden-summer", dark = "evening" },
    ["retrobox"]         = { light = "retrobox", dark = "retrobox", mode = "dark" },
    ["rose-pine-moon"]   = { light = "rose-pine-dawn", dark = "rose-pine-moon" },
    ["rose-pine-dawn"]   = { light = "rose-pine-dawn", dark = "rose-pine-moon" },
    ["peachpuff"]        = { light = "peachpuff", dark = "peachpuff", mode = "light" },
    ["oxocarbon"]        = { light = "oxocarbon", dark = "oxocarbon", mode = "dark" },
    ["blue"]             = { light = "blue", dark = "blue", mode = "dark" },
    ["midnight"]         = { light = "morning", dark = "midnight" },
}

local schedule = {
    { from = "00:01", theme = "oxocarbon" },
    { from = "01:00", theme = "midnight" },
    { from = "02:00", theme = "cyberdream" },
    { from = "05:00", theme = "rose-pine-dawn" },
    { from = "06:00", theme = "kanagawa-lotus" },
    { from = "07:00", theme = "retrobox" },
    { from = "08:20", theme = "cyberdream" },
    { from = "13:00", theme = "kanagawa-wave" },
    { from = "14:00", theme = "cyberdream" },
    { from = "16:00", theme = "fluoromachine" },
    { from = "17:00", theme = "rose-pine-moon" },
    { from = "18:00", theme = "cyberdream" },
    { from = "19:00", theme = "evening" },
    { from = "20:00", theme = "retrobox" },
    { from = "21:00", theme = "kanagawa-dragon" },
    { from = "22:00", theme = "peachpuff" },
    { from = "22:30", theme = "cyberdream" },
    { from = "23:00", theme = "fluoromachine" },
    { from = "23:50", theme = "blue" },
}

-- Per-theme Neovide options. Themes not listed inherit `neovide_default`.
-- Set `transparent = false` for themes whose colours wash out behind a
-- translucent window; set `opacity` to override the transparency amount (0..1).
local neovide_default = { transparent = true, opacity = 0.8, normal_opacity = 0.85 }
local neovide_opts = {
    peachpuff = { transparent = false },
    blue      = { transparent = false },
    retrobox  = { transparent = false },
    oxocarbon = { transparent = false },
}

local function apply_neovide_opts(theme)
    local o = neovide_opts[theme] or {}
    local transparent = o.transparent
    if transparent == nil then transparent = neovide_default.transparent end
    if transparent then
        vim.g.neovide_opacity = o.opacity or neovide_default.opacity
        vim.g.neovide_normal_opacity = o.normal_opacity or neovide_default.normal_opacity
    else
        vim.g.neovide_opacity = 0.9
        vim.g.neovide_normal_opacity = 0.95
    end
end

local alacritty = require("core.extras.alacritty")

local function current_theme()
    local now = tonumber(os.date("%H")) * 60 + tonumber(os.date("%M"))
    local theme = schedule[#schedule].theme
    for _, entry in ipairs(schedule) do
        local h, m = entry.from:match("(%d+):(%d+)")
        if now >= tonumber(h) * 60 + tonumber(m) then theme = entry.theme end
    end
    return theme
end

-- Returns "light"/"dark" for a theme by finding which side of `variants` it is, nil if unknown.
local function mode_of(theme)
    local own = variants[theme]
    if own and own.mode then return own.mode end
    for _, v in pairs(variants) do
        if v.dark == theme then return "dark" end
        if v.light == theme then return "light" end
    end
end

-- Keep `vim.o.background` in sync with whatever theme is set, however it's set
-- (the scheduler, FzfLua colorschemes, a manual :colorscheme, ...).
vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("ThemeBackgroundSync", { clear = true }),
    callback = function(args)
        local mode = mode_of(args.match)
        if mode then
            vim.o.background = mode
        end
    end,
})

local function dashboard_hl()
    if vim.o.background == "dark" then return "#ffc080" end
    if vim.o.background == "light" then return "#af20f0" end
end

return {
    apply = function()
        local theme = current_theme()

        if not vim.g.neovide then
            -- terminal: swap to the variant matching the terminal background
            local v = variants[theme] or {}
            local light = alacritty.is_light()
            if light == true and v.light then
                theme = v.light
            elseif light == false and v.dark then
                theme = v.dark
            end
            vim.cmd("colorscheme cyberdream")
        else
            -- `vim.o.background` is handled by the ColorScheme autocmd above.
            apply_neovide_opts(theme)
            vim.cmd("colorscheme " .. theme)
            vim.o.background = mode_of(theme)
        end

        vim.api.nvim_set_hl(0, 'DashboardHeader', { fg = dashboard_hl() })
    end,
}
