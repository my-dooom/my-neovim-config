-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Force autoformat-on-save ON globally by default (overrides any stale
-- <leader>uf / <leader>uF toggle state from a previous session).
vim.g.autoformat = true

-- 4-space indentation (LazyVim defaults to 2). Kept here rather than after
-- lazy.setup() so it applies before any plugin or buffer is loaded.
vim.o.tabstop = 4 -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 4 -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 4 -- Number of spaces inserted when indenting
