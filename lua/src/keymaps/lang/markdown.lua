-- multiple plugins might have shortcuts in markdown files

-- todo:
-- - re-test nabla.nvim stability before uncommenting these

-- nabla.nvim -----------------------------------------------

-- vim.keymap.set("n", "<leader>np", function()
--     require("nabla").popup({
--         border = "rounded" -- Customize border style: `single`, `double`, or `rounded`
--     })
-- end, { noremap = true, unique = true, desc = "popup mathjax preview (for expr under cursor)" })
--
-- vim.keymap.set("n", "<leader>ni", function()
--     require("nabla").toggle_virt({
--         autogen = true, -- auto-regenerate ASCII art when exiting insert mode
--         silent = false, -- silents error messages
--         align_center = false,
--     })
-- end, { noremap = true, unique = true, desc = "toggle inline mathjax preview" })
