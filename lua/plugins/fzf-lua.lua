return {
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        cmd = "FzfLua",
        opts = {},
        -- Declared as lazy `keys` (not vim.keymap.set in config): LazyVim skips its
        -- own default for any lhs managed by lazy, otherwise its <leader>gb
        -- (Git Blame Line) would override this map on VeryLazy.
        keys = {
            {
                "<leader>gb",
                function()
                    require("fzf-lua").git_bcommits()
                end,
                desc = "Git FZF (B)commits",
            },
            {
                "<leader>gs",
                function()
                    require("fzf-lua").git_status()
                end,
                desc = "Git FZF (S)tatus",
            },
        },
    },

    -- The telescope extra also maps <leader>gs; drop it so the map above always wins.
    {
        "nvim-telescope/telescope.nvim",
        optional = true,
        keys = {
            { "<leader>gs", false },
        },
    },

    -- Make `gI` always useful. Pyright/basedpyright (and many other servers)
    -- do NOT implement `textDocument/implementation`, so a plain implementation
    -- keymap errors or stays unbound. This dispatcher uses fzf-lua's real
    -- implementation picker where the server supports it (Go/C++/Rust/Java)
    -- and falls back to definitions otherwise (e.g. Python), so `gI` always
    -- jumps somewhere useful for debugging.
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                ["*"] = {
                    keys = {
                        {
                            "gI",
                            function()
                                local fzf = require("fzf-lua")
                                local opts = { jump_to_single_result = true }
                                for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                                    local caps = c.server_capabilities
                                    if caps and caps.implementationProvider then
                                        return fzf.lsp_implementations(opts)
                                    end
                                end
                                return fzf.lsp_definitions(opts)
                            end,
                            desc = "Goto Implementation / Definition (FZF)",
                        },
                    },
                },
            },
        },
    },
}
