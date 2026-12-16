-- main keymap files

-- lsp related keymaps
require("src.keymaps.lsp")

-- other neotree keymaps. also see plugin-configs/neotree
require("src.keymaps.neotree")

-- language-specific keymaps
doallin("src/keymaps/lang")

-- util keymaps for within the editing buffer
doallin("src/keymaps/buffer")

-- tool keymaps for the whole editor
doallin("src/keymaps/editor")

require("src.keymaps.projects")
require("src.keymaps.fmt")
require("src.keymaps.commands")


-- essentials

-- Settings
-----------------------------------------------------------------------------------

-- copy to system clipboard
vim.keymap.set("v", "<leader>y", '"+y', { noremap = true, silent = false, desc = "yank to system clipboard" })

-- paste in insert mode
vim.keymap.set("i", "<C-'>", "<C-r>\"", { noremap = true, silent = false, desc = "paste in insert mode" })

-- move around in insert mode
vim.keymap.set("i", "<C-]>", "<C-o>$", { noremap = true, silent = false, desc = "$ in insert mode" })
-- \/ this one for some reason doesn't let me leave insert mode... investigate later
-- vim.keymap.set("i", "<C-[>", "<C-o>0", { noremap = true, silent = false, desc = "0 in insert mode" })


-- greek
vim.keymap.set({ "n", "v" }, "α", "a");
vim.keymap.set({ "n", "v" }, "ι", "i");
vim.keymap.set({ "n", "v" }, "ρ", "r");
vim.keymap.set({ "n", "v" }, "δ", "d");
vim.keymap.set({ "n", "v" }, "ω", "v");
vim.keymap.set({ "n", "v" }, "Ω", "V");
vim.keymap.set({ "n", "v" }, "υ", "y");
vim.keymap.set({ "n", "v" }, "π", "p");
vim.keymap.set({ "n", "v" }, "θ", "u");
vim.keymap.set({ "n", "v" }, "<C-ρ>", "<C-r>");
vim.keymap.set("v", "<leader>υ", '"+y')

-- disable recording
vim.keymap.set("n", "q", "<Nop>")
-- quick exit on typo
vim.api.nvim_create_user_command('Qa', function()
    vim.cmd("Neotree close")
    vim.cmd("qa")
end, {})

-- open diagnostic in float
vim.keymap.set("n", "<Space>d", vim.diagnostic.open_float, { noremap = true, unique = true, desc = "view diagnostics" })

-- exit terminal with esc
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { noremap = true, unique = true, desc = "exit terminal mode" })

-- wrap text
vim.keymap.set("n", "<leader>ww", "<cmd>set wrap<CR>", { noremap = true, unique = true, desc = "turn on text wrap" })
vim.keymap.set("n", "<leader>wn", "<cmd>set nowrap<CR>", { noremap = true, unique = true, desc = "turn off text wrap" })


-- macos clipboard
vim.keymap.set({ "n", "v" }, "<D-v>", '"+p', { noremap = true, unique = true, desc = "paste from sys clipboard" })
vim.keymap.set("i", "<D-v>", '<Esc>"+pA', { noremap = true, unique = true, desc = "paste from sys clipboard" })
vim.keymap.set("i", "<C-v>", '<Esc>"+pA', { noremap = true, unique = true, desc = "paste from sys clipboard" })
vim.keymap.set({ "n", "v" }, "<D-c>", '"+y', { noremap = true, unique = true, desc = "copy to sys clipboard" })


vim.keymap.set({ "v" }, "<Backspace>", "c")

-- use natural wheel scrolling
------------------------------

vim.o.scrolloff = 4 -- keep 4 lines from end of screen

vim.keymap.set({ "n", "v", "c" }, "<ScrollWheelUp>", "<Up>", { noremap = true, silent = true, unique = true })
vim.keymap.set({ "n", "v", "c" }, "<ScrollWheelDown>", "<Down>", { noremap = true, silent = true, unique = true })

vim.keymap.set({ "i" }, "<ScrollWheelUp>", "<C-o><C-y>", { noremap = true, silent = true, unique = true })
vim.keymap.set({ "i" }, "<ScrollWheelDown>", "<C-o><C-e>", { noremap = true, silent = true, unique = true })
vim.keymap.set("", "<ScrollWheelLeft>", "<Left>", { noremap = true, silent = true })
vim.keymap.set("", "<ScrollWheelRight>", "<Right>", { noremap = true, silent = true })

-- move half a window down
vim.keymap.set("n", "<C-s>", "<C-d>", { noremap = true, silent = false, unique = true })
vim.keymap.set("n", "<C-j>", "<C-d>", { noremap = true, silent = false, unique = true })
vim.keymap.set("n", "<C-k>", "<C-u>", { noremap = true, silent = false, unique = true })

-- window managment
-----------------------------------------------------------------------------------

-- moving between vsplit
vim.keymap.set("n", "<leader>]", "<C-w>l", { noremap = true, unique = true, desc = "switch to right window" })
vim.keymap.set("n", "<M-]>", "<C-w>l", { noremap = true, unique = true, desc = "switch to right window" })
-- vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, unique = true, desc = "switch to right window" })
vim.keymap.set("n", "<leader>[", "<C-w>h", { noremap = true, unique = true, desc = "switch to left window" })
vim.keymap.set("n", "<M-[>", "<C-w>h", { noremap = true, unique = true, desc = "switch to left window" })
-- vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, unique = true, desc = "switch to left window" })

-- moving between split

vim.keymap.set("n", "<leader>=", "<C-w>k", { noremap = true, unique = true, desc = "switch to up window" })
vim.keymap.set("n", "<M-'>", "<C-w>k", { noremap = true, unique = true, desc = "switch to up window" })
vim.keymap.set("n", "<leader>\\", "<C-w>j", { noremap = true, unique = true, desc = "switch to down window" })
vim.keymap.set("n", "<M-\\>", "<C-w>j", { noremap = true, unique = true, desc = "switch to down window" })

-- open terminal in current window
vim.keymap.set("n", "T", "<cmd>terminal<CR>", { noremap = true, unique = true, desc = "make current window a terminal" })

-- split into top n bottom
vim.keymap.set("n", "<leader>ss", "<cmd>split<CR>",
    { noremap = true, unique = true, desc = "split current window into top & bottom" })
vim.keymap.set("n", "<leader>sd", "<cmd>split<CR>",
    { noremap = true, unique = true, desc = "split current window into top & bottom" })

-- split vertically
vim.keymap.set("n", "<leader>vs", "<cmd>vs<CR>",
    { noremap = true, unique = true, desc = "split current window into left & right" })
vim.keymap.set("n", "<leader>sv", "<cmd>vs<CR>",
    { noremap = true, unique = true, desc = "split current window into left & right" })

-- terminal to the side
vim.keymap.set("n", "<leader>vt", "<cmd>vs<CR><cmd>terminal<CR>a",
    { unique = true, desc = "open terminal in right half" })

-- create terminal below
vim.keymap.set("n", "<leader>td", "<cmd>split<CR><cmd>terminal<CR>8<C-W>_a",
    { noremap = true, unique = true, desc = "open terminal below" })
vim.keymap.set("n", "<leader>T", "<cmd>split<CR><cmd>terminal<CR>8<C-W>_a",
    { noremap = true, unique = true, desc = "open terminal below" })

-- open neovim settings
vim.keymap.set("n", "<leader>nedit", function()
    local nconf_path = vim.fn.stdpath("config")
    vim.api.nvim_set_current_dir(nconf_path)
end, { noremap = true, unique = true, silent = false, desc = "open nvim config directory" })

-- reload current file
vim.keymap.set(
    "n",
    "<leader>rf",
    "<cmd>w<CR><cmd>e %<CR>",
    {
        silent = false,
        noremap = true,
        unique = true,
        desc = "reload current file",
    }
)

-- open current file with default application
vim.keymap.set(
    "n",
    "<leader>oc",
    function() vim.ui.open(vim.fn.expand("%:p")) end,
    {
        unique = true,
        noremap = true,
        desc = "open current file with default application"
    }
)


-- go to previous buffer
vim.keymap.set(
    "n",
    "<Space>b",
    "<C-6>",
    {
        desc = "go to previous buffer",
        silent = false,
        unique = true,
        noremap = true,
    }
)
