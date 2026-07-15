return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                python = { "black" },
            },
        },
    },

    -- make sure black is installed via mason
    {
        "mason-org/mason.nvim",
        opts = { ensure_installed = { "black" } },
    },
}
