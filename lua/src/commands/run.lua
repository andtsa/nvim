-- running files in-place
---------------------------------------------------

vim.api.nvim_create_user_command("RunFile", function()
    local file = vim.fn.expand("%:p") -- Get full path of the current file
    local ext = vim.fn.expand("%:e")  -- Get file extension

    local commands = {
        hs  = "runghc",
        lua = "lua",
        py  = "python3",
        rs  = "cargo run",
        sh  = vim.fn.executable("zsh") == 1 and "zsh" or "sh",
        js  = "node",
        r   = "Rscript",
        R   = "Rscript",
    }

    local cmd = commands[ext]

    if cmd then
        vim.cmd("!" .. cmd .. " " .. vim.fn.shellescape(file))
    else
        print("No run command configured for ." .. ext .. " files")
    end
end, {})
