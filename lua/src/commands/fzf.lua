local M = {}

local cd_script = vim.fn.stdpath("config") .. "/lua/scripts/fzf-cd.sh"
local project_script = vim.fn.stdpath("config") .. "/lua/scripts/fzf-projects.sh"

local function fd_cmd(root, depth)
    return string.format("%s %s %s", cd_script, vim.fn.shellescape(root), depth or "")
end

local function cd_action()
    return function(selected)
        if not selected or #selected == 0 then return end
        local dir = selected[#selected] -- first element may be keybind name (fzf >=0.53)
        if vim.fn.isdirectory(dir) == 0 then
            vim.notify("Not a directory: " .. dir, vim.log.levels.WARN)
            return
        end
        vim.cmd("cd " .. vim.fn.fnameescape(dir))
        vim.notify("cwd → " .. dir, vim.log.levels.INFO)
    end
end

function M.pick_cd()
    local root = vim.fn.getcwd()
    require("fzf-lua").fzf_exec(fd_cmd(root, 1), {
        prompt    = "cd [" .. vim.fn.fnamemodify(root, ":~") .. "]> ",
        previewer = false,
        fzf_opts  = { ["--no-multi"] = true },
        actions   = { ["default"] = cd_action() },
    })
end

function M.pick_project()
    local roots = {
        "~/proj", "~/uni", "~/loop", "~/.config",
        "~/chess", "~/Documents/notes", "~/uni/hackinglab/",
    }
    local args = {}
    for _, p in ipairs(roots) do
        local expanded = vim.fn.expand(p)
        if vim.fn.isdirectory(expanded) == 1 then
            table.insert(args, vim.fn.shellescape(expanded))
        end
    end
    if #args == 0 then
        vim.notify("No project paths found", vim.log.levels.WARN)
        return
    end
    require("fzf-lua").fzf_exec(project_script .. " " .. table.concat(args, " "), {
        prompt    = "Project> ",
        previewer = false,
        fzf_opts  = { ["--no-multi"] = true },
        actions   = { ["default"] = cd_action() },
    })
end

vim.api.nvim_create_user_command("PickCd", M.pick_cd, {})
vim.api.nvim_create_user_command("PickProject", M.pick_project, {})

return M
