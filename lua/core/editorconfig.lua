-- nvim's built-in EditorConfig support reads `.editorconfig` in the file's
-- directory and every parent. If one of those is a *directory* -- like
-- /nfs/.editorconfig on the CERN TN VMs, owned by root -- reading it fails
-- with "Is a directory", and opening any file below it raises an error.
-- Keep EditorConfig, but turn that failure into a single warning. Files below
-- such a directory then get no EditorConfig settings at all, because nvim
-- applies nothing once parsing fails.

local ok, editorconfig = pcall(require, "editorconfig")
if not ok then return end

local config = editorconfig.config
local warned = {}

-- the parent directory holding a `.editorconfig` directory, for the message
local function culprit(buf)
    for dir in vim.fs.parents(vim.api.nvim_buf_get_name(buf)) do
        if vim.fn.isdirectory(dir .. "/.editorconfig") == 1 then
            return dir .. "/.editorconfig"
        end
    end
end

editorconfig.config = function(buf)
    local ok_, err = pcall(config, buf)
    if ok_ then return end
    buf = buf or vim.api.nvim_get_current_buf()
    local where = culprit(buf)
    local key = where or tostring(err)
    if warned[key] then return end
    warned[key] = true
    vim.notify(
        where and ("EditorConfig skipped below %s: it is a directory, not a file"):format(vim.fs.dirname(where))
        or ("EditorConfig failed: %s"):format(err),
        vim.log.levels.WARN)
end
