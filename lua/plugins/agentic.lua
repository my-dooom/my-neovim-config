return {
    "carlos-algms/agentic.nvim",

    --- @type agentic.PartialUserConfig
    opts = {
        provider = "copilot-acp",
        acp_providers = {
            ["copilot-acp"] = {
                command = "C:/Users/miszc/AppData/Local/Microsoft/WinGet/Packages/GitHub.Copilot_Microsoft.Winget.Source_8wekyb3d8bbwe/copilot.exe",
                args = { "--acp" },
                -- agentic.nvim reads the model per provider; a top-level `model`
                -- option doesn't exist and was silently ignored.
                initial_model = "gpt-5.2",
            },
        },
    },

    -- these are just suggested keymaps; customize as desired
    keys = {
        {
            "<C-\\>",
            function()
                require("agentic").toggle()
            end,
            mode = { "n", "v", "i" },
            desc = "Toggle Agentic Chat",
        },
        {
            "<C-'>",
            function()
                require("agentic").add_selection_or_file_to_context()
            end,
            mode = { "n", "v" },
            desc = "Add file or selection to Agentic to Context",
        },
        {
            "<C-,>",
            function()
                require("agentic").new_session()
            end,
            mode = { "n", "v", "i" },
            desc = "New Agentic Session",
        },
        {
            "<A-i>r", -- ai Restore
            function()
                require("agentic").restore_session()
            end,
            desc = "Agentic Restore session",
            silent = true,
            mode = { "n", "v", "i" },
        },
        {
            "<leader>ad", -- ai Diagnostics
            function()
                require("agentic").add_current_line_diagnostics()
            end,
            desc = "Add current line diagnostic to Agentic",
            mode = { "n" },
        },
        {
            "<leader>aD", -- ai all Diagnostics
            function()
                require("agentic").add_buffer_diagnostics()
            end,
            desc = "Add all buffer diagnostics to Agentic",
            mode = { "n" },
        },
    },
}
