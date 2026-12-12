return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = {
            -- mason = false removes clangd from mason-lspconfig's ensure_installed AND
            -- automatic_enable bookkeeping entirely, so the custom `setup.clangd` below
            -- is the ONLY code path that can ever call vim.lsp.enable("clangd").
            -- Relying on mason-lspconfig's automatic_enable.exclude alone isn't
            -- version-safe: on some mason-lspconfig/LazyVim version combos it still
            -- races with this override and attaches clangd twice (two "clangd"
            -- clients, same root dir, in :LspInfo).
            clangd = {
                mason = false,
                -- Same flags as LazyVim's clangd extra (lists aren't merged, so they
                -- must all be repeated) plus --log=error: clangd logs every request
                -- to stderr at info level, which Neovim writes to lsp.log as ERROR
                -- lines and grew it to tens of MB.
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--header-insertion=iwyu",
                    "--completion-style=detailed",
                    "--function-arg-placeholders",
                    "--fallback-style=llvm",
                    "--log=error",
                },
            },
        },
        setup = {
            -- Force a single, deterministic enable path for clangd.
            clangd = function(server, server_opts)
                vim.lsp.config(server, server_opts)
                vim.lsp.enable(server)
                return true -- tell LazyVim not to let mason-lspconfig also auto-enable it
            end,
        },
    },
}
