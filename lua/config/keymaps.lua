-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Insert new line above without going into insert mode
-- Only apply in normal file buffers, not in plugin UIs (neo-tree, telescope, quickfix, etc.)
local special_fts = {
    NvimTree = true,
    ["neo-tree"] = true,
    TelescopePrompt = true,
    lazy = true,
    mason = true,
    qf = true,
    help = true,
}

local function insert_line_above()
    -- Buffer API instead of "moO<Esc>`o": doesn't overwrite mark `o` and honours a count.
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local lines = {}
    for i = 1, vim.v.count1 do
        lines[i] = ""
    end
    vim.api.nvim_buf_set_lines(0, row - 1, row - 1, false, lines)
    vim.api.nvim_win_set_cursor(0, { row + #lines, col })
end

local function map_cr(buf)
    if vim.bo[buf].buftype ~= "" or not vim.bo[buf].modifiable or special_fts[vim.bo[buf].filetype] then
        return
    end
    -- Already mapped here (by us on an earlier BufEnter, or by a plugin): leave it alone.
    for _, map in ipairs(vim.api.nvim_buf_get_keymap(buf, "n")) do
        if map.lhs == "<CR>" then
            return
        end
    end
    vim.keymap.set(
        "n",
        "<CR>",
        insert_line_above,
        { desc = "Insert new line above (stay in normal mode)", buffer = buf }
    )
end

vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("user_cr_newline", { clear = true }),
    callback = function(ev)
        map_cr(ev.buf)
    end,
})

-- This file runs on VeryLazy, after BufEnter already fired for files opened from
-- the command line (`nvim foo.cpp`), so map the buffers that are already loaded.
for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
        map_cr(buf)
    end
end
