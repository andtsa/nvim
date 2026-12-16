-- facts about the machine nvim runs on, worked out once at startup.
-- Loaded first from init.lua, because it may redirect XDG paths.
--
-- * slow home: $HOME on a network filesystem (AFS at CERN, NFS, SMB, FUSE).
--   Writes there are slow, and AFS ones fail once the Kerberos token expires,
--   so state and cache (swap, shada, undo, logs, bytecode cache) move to local
--   disk. Plugins stay in stdpath("data"): they are mostly read, and reads are
--   served from the filesystem's client cache.
-- * offline: no internet (CERN Technical Network). Nothing is downloaded or
--   installed automatically; plugins, mason servers and parsers must already
--   be present (see README, "Offline machines").
--   NVIM_OFFLINE=1 / NVIM_OFFLINE=0 forces it. Otherwise one TCP connect to
--   github.com (~30 ms online, 1 s timeout offline), cached per host for a day.

local M = {}

local uv = vim.uv

-- statfs(2) f_type magic numbers of network filesystems
local NETWORK_FS = {
    [0x6969]     = "nfs",
    [0x5346414F] = "afs",  -- OpenAFS
    [0x6B414653] = "kafs", -- in-kernel AFS client
    [0xFF534D42] = "cifs",
    [0xFE534D42] = "smb2",
    [0x65735546] = "fuse", -- EOS, sshfs, ...
}

function M.slow_fs(path)
    if path:match("^/afs/") or path:match("^/eos/") then return true end
    local st = uv.fs_statfs(path)
    return st ~= nil and NETWORK_FS[st.type] ~= nil
end

local function mkdir_p(dir)
    vim.fn.mkdir(dir, "p", tonumber("700", 8))
    return vim.fn.isdirectory(dir) == 1
end

-- 1) relocate state and cache off a network home ----------------------------

M.slow_home = M.slow_fs(vim.fn.stdpath("state"))

-- First match wins:
--   $NVIM_LOCAL_DIR             explicit override
--   /opt/$USER/nvim             if /opt/$USER exists and is writable (personal VMs)
--   /var/tmp/$USER-nvim         survives reboots; systemd-tmpfiles ages out files
--                               idle for 30 days, which only costs old swap/undo
local function local_base(user)
    if vim.env.NVIM_LOCAL_DIR and vim.env.NVIM_LOCAL_DIR ~= "" then
        return vim.env.NVIM_LOCAL_DIR
    end
    local opt = "/opt/" .. user
    if vim.fn.isdirectory(opt) == 1 and vim.fn.filewritable(opt) == 2 then
        return opt .. "/nvim"
    end
    return (vim.fn.isdirectory("/var/tmp") == 1 and "/var/tmp" or uv.os_tmpdir()) .. "/" .. user .. "-nvim"
end

if M.slow_home then
    local base = local_base(vim.env.USER or uv.os_get_passwd().username)
    if mkdir_p(base) then
        M.local_dir = base
        -- read at call time by stdpath(): moves shada, logs (lsp, mason), lazy
        -- state and vim.loader's bytecode cache. Data (plugins) stays put.
        vim.env.XDG_STATE_HOME = base .. "/state"
        vim.env.XDG_CACHE_HOME = base .. "/cache"
        -- these two were computed from the old paths before init.lua ran
        vim.o.directory = base .. "/state/nvim/swap//"
        vim.o.undodir = base .. "/state/nvim/undo//"
    end
end

-- 2) online / offline ---------------------------------------------------------

local function probe_online(timeout_ms)
    local done, ok = false, false
    local tcp = uv.new_tcp()
    uv.getaddrinfo("github.com", "443", { socktype = "stream" }, function(err, res)
        if err or not res or not res[1] then
            done = true
            return
        end
        tcp:connect(res[1].addr, 443, function(cerr)
            ok, done = cerr == nil, true
        end)
    end)
    vim.wait(timeout_ms, function() return done end, 10)
    if not tcp:is_closing() then tcp:close() end
    return ok
end

local function detect_offline()
    local forced = vim.env.NVIM_OFFLINE
    if forced == "1" then return true end
    if forced == "0" then return false end

    -- cache must be per host, so never on the (possibly shared) network home
    local cache_dir = M.local_dir or vim.fn.stdpath("cache")
    local cache = cache_dir .. "/online-probe"
    local st = uv.fs_stat(cache)
    if st and os.time() - st.mtime.sec < 24 * 3600 then
        local f = io.open(cache)
        if f then
            local v = f:read("*l")
            f:close()
            if v == "offline" or v == "online" then return v == "offline" end
        end
    end

    local offline = not probe_online(1000)
    if mkdir_p(cache_dir) then
        local f = io.open(cache, "w")
        if f then
            f:write(offline and "offline\n" or "online\n")
            f:close()
        end
    end
    return offline
end

M.offline = detect_offline()

return M
