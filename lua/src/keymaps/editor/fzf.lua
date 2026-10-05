-- fuzzy finder popup

local fzf = require("fzf-lua")
local cmds = require("src.commands.fzf")

-- file finding
vim.keymap.set("n", "ff", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "fr", fzf.oldfiles, { desc = "Recent files" })
vim.keymap.set("n", "fs", fzf.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "fc", fzf.grep_cword, { desc = "Grep word under cursor" })
vim.keymap.set("v", "fc", fzf.grep_visual, { desc = "Grep selection" })
vim.keymap.set("v", "fs", fzf.grep_visual, { desc = "Grep selection" })
vim.keymap.set("n", "ft", "<cmd>TodoFzfLua<cr>", { desc = "Find todos" })
vim.keymap.set("n", "fj", fzf.jumps, { desc = "Position jumps (<C-o>/<C-p>)" })

-- directory navigation
vim.keymap.set("n", "<leader>cd", cmds.pick_cd, { desc = "cd: pick directory" })
vim.keymap.set("n", "<Space><Space>c", cmds.pick_cd, { desc = "cd: pick directory" })
vim.keymap.set("n", "<leader>fp", cmds.pick_project, { desc = "Project explorer" })
vim.keymap.set("n", "fp", cmds.pick_project, { desc = "Project explorer" })

-- LSP
vim.keymap.set("n", "<leader>gr", fzf.lsp_references, { desc = "LSP references" })
vim.keymap.set("n", "<leader>gc", fzf.lsp_incoming_calls, { desc = "LSP incoming calls" })
vim.keymap.set("n", "<leader>go", fzf.lsp_outgoing_calls, { desc = "LSP outgoing calls" })
-- vim.keymap.set("n", "<leader>gtd", fzf.lsp_type_definitions, { desc = "LSP type definitions" })
vim.keymap.set("n", "<leader>gi", fzf.lsp_implementations, { desc = "LSP implementations" })
vim.keymap.set("n", "<leader>gl", fzf.lsp_declarations, { desc = "LSP declarations" })
vim.keymap.set("n", "<leader>gdf", fzf.lsp_definitions, { desc = "LSP definitions" })
vim.keymap.set("n", "<leader>gds", fzf.lsp_document_symbols, { desc = "LSP document symbols" })
vim.keymap.set("n", "<leader>gws", fzf.lsp_workspace_symbols, { desc = "LSP workspace symbols" })
vim.keymap.set("n", "gd", fzf.lsp_definitions, { desc = "Go to definition" })

-- misc
vim.keymap.set("n", "<leader>fc", fzf.colorschemes, { desc = "Colourscheme picker" })
vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "Open buffers" })
