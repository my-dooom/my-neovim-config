-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Disable swap files for agentic.nvim buffers (Unicode names break swap on Windows)
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("user_agentic_noswap", { clear = true }),
    pattern = { "AgenticChat", "AgenticInput", "AgenticCode", "AgenticFiles", "AgenticDiagnostics", "AgenticTodos" },
    callback = function()
        vim.opt_local.swapfile = false
    end,
})
