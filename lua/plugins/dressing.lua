-- Telescope extra hijacks vim.ui.input via dressing; keep dressing only for select so Snacks.input owns input
return {
    "stevearc/dressing.nvim",
    opts = { input = { enabled = false } },
    init = function()
        ---@diagnostic disable-next-line: duplicate-set-field
        vim.ui.select = function(...)
            require("lazy").load({ plugins = { "dressing.nvim" } })
            return vim.ui.select(...)
        end
    end,
}
