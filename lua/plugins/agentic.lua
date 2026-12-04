local agentic_filetypes = { "AgenticChat", "AgenticInput", "AgenticCode", "AgenticFiles", "AgenticDiagnostics" }

local agentic = {
    "carlos-algms/agentic.nvim",

    --- @type agentic.PartialUserConfig
    opts = {
        debug = false,
        provider = "copilot-acp",
        acp_providers = {
            ["copilot-acp"] = {
                command = "C:\\Users\\mszczesn\\AppData\\Local\\pnpm\\copilot.CMD",
                args = { "--acp" },
                initial_model = "claude-opus-5.5",
                -- default_mode = "plan",
                -- default_thought_level = "high",
            },
        },

        -- acp_configs = {
        --     session_cwd = function(current_cwd)
        --         return vim.fs.root(current_cwd, ".git")
        --     end,
        -- },

        windows = {
            position = "right", -- "right" | "left" | "bottom"
            width = "40%",
            height = "30%",
            stack_width_ratio = 0.4,
            chat = { win_opts = {} },
            input = { height = 10, win_opts = {} },
            code = { max_height = 15, win_opts = {} },
            files = { max_height = 10, win_opts = {} },
            diagnostics = { max_height = 10, win_opts = {} },
            todos = { display = true, max_height = 10, win_opts = {} },
        },

        -- Shows context usage and cost in the chat header once the agent reports it
        headers = {
            chat = function(parts, session_state)
                local header = parts.title
                if parts.context then
                    header = header .. " [" .. parts.context .. "]"
                end
                if session_state then
                    local model = session_state:get_model_name()
                    if model then
                        header = header .. " | " .. model
                    end
                    local used, size = session_state:get_context_used(), session_state:get_context_size()
                    if used and size then
                        header = header .. " | " .. used .. "/" .. size
                    end
                    local cost = session_state:get_cost_amount()
                    if cost then
                        local currency = session_state:get_cost_currency()
                        header = header .. " | " .. (currency and currency .. " " or "") .. cost
                    end
                end
                if parts.suffix then
                    header = header .. " • " .. parts.suffix
                end
                return header
            end,
        },

        keymaps = {
            widget = {
                close = "q",
                change_mode = { { "<S-Tab>", mode = { "i", "n", "v" } } },
                switch_provider = "<localLeader>s",
                switch_model = "<localLeader>m",
                change_thought_level = "<localLeader>t",
                open_options = "<localLeader>o",
                select_session = "<localLeader>l",
                next_session = "<localLeader>]",
                prev_session = "<localLeader>[",
                destroy_session = "<localLeader>D",
            },
            prompt = {
                submit = { "<CR>", { "<C-s>", mode = { "i", "n", "v" } } },
                paste_image = {
                    { "<localLeader>p", mode = { "n" } },
                    { "<C-v>", mode = { "i" } },
                },
                accept_completion = { { "<Tab>", mode = { "i" } } },
            },
            chat = {
                next_heading = "]]",
                prev_heading = "[[",
                next_tool_call = "]t",
                prev_tool_call = "[t",
            },
            diff_preview = {
                next_hunk = "]c",
                prev_hunk = "[c",
            },
            permission = {
                cycle_next = "<C-n>",
                cycle_prev = "<C-p>",
            },
        },

        file_picker = { enabled = true, auto_trigger = true },
        slash_commands = { auto_trigger = true },
        image_paste = { enabled = true },
        auto_scroll = { threshold = 10 },

        diff_preview = {
            enabled = true,
            layout = "split", -- "split" | "inline"
            center_on_navigate_hunks = true,
        },

        folding = {
            tool_calls = { enabled = true, threshold = 10, fold_on_error = false },
        },

        tool_calls = {
            title = {
                max_length = 50,
                truncate_title_kinds = { "execute", "think", "SubAgent", "fetch", "search" },
            },
        },

        settings = { move_cursor_to_chat_on_submit = true },
        provider_switcher = { hide_unhealthy_providers = true },

        hooks = {
            on_response_complete = function(data)
                if not data.success then
                    vim.notify("Agentic error: " .. vim.inspect(data.error), vim.log.levels.ERROR)
                end
            end,
            on_request_permission = function(data)
                local tool = data.request.toolCall
                vim.notify("Agentic needs permission for: " .. (tool.title or tool.kind or "action"))
            end,
        },
    },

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
        {
            "<leader>ao",
            function()
                require("agentic").open({ auto_add_to_context = false })
            end,
            desc = "Agentic Open (no context)",
        },
        {
            "<leader>aq",
            function()
                require("agentic").close()
            end,
            desc = "Agentic Hide chat",
        },
        {
            "<leader>af",
            function()
                require("agentic").add_file()
            end,
            desc = "Agentic Add current file",
        },
        {
            "<leader>av",
            function()
                require("agentic").add_selection()
            end,
            mode = { "v" },
            desc = "Agentic Add selection",
        },
        {
            "<leader>as",
            function()
                require("agentic").stop_generation()
            end,
            desc = "Agentic Stop generation",
        },
        {
            "<leader>al",
            function()
                require("agentic").select_session()
            end,
            desc = "Agentic List sessions",
        },
        {
            "<leader>a]",
            function()
                require("agentic").next_session()
            end,
            desc = "Agentic Next session",
        },
        {
            "<leader>a[",
            function()
                require("agentic").prev_session()
            end,
            desc = "Agentic Prev session",
        },
        {
            "<leader>ax",
            function()
                require("agentic").destroy_session()
            end,
            desc = "Agentic Destroy session",
        },
        {
            "<leader>an",
            function()
                require("agentic").new_session_with_provider()
            end,
            desc = "Agentic New session with provider",
        },
        {
            "<leader>ap",
            function()
                require("agentic").switch_provider()
            end,
            desc = "Agentic Switch provider",
        },
        {
            "<leader>aR",
            function()
                vim.ui.input({ prompt = "Session ID: " }, function(id)
                    if id and id ~= "" then
                        require("agentic").restore_session_by_id(id)
                    end
                end)
            end,
            desc = "Agentic Restore session by ID",
        },
        {
            "<leader>aL",
            function()
                require("agentic").rotate_layout()
            end,
            desc = "Agentic Rotate layout",
        },
    },
}

local lualine = {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
        opts.options = opts.options or {}
        opts.options.disabled_filetypes = opts.options.disabled_filetypes or {}
        for _, kind in ipairs({ "statusline", "winbar" }) do
            local list = opts.options.disabled_filetypes[kind] or {}
            vim.list_extend(list, agentic_filetypes)
            opts.options.disabled_filetypes[kind] = list
        end
    end,
}

local render_markdown = {
    "MeanderingProgrammer/render-markdown.nvim",
    optional = true,
    opts = function(_, opts)
        opts.file_types = opts.file_types or { "markdown" }
        table.insert(opts.file_types, "AgenticChat")
    end,
    ft = { "AgenticChat" },
}

-- Let Agentic's own `/` and `@` completion own the prompt buffer
local blink = {
    "saghen/blink.cmp",
    optional = true,
    opts = function(_, opts)
        local enabled = opts.enabled
        opts.enabled = function()
            if vim.bo.filetype == "AgenticInput" then
                return false
            end
            if type(enabled) == "function" then
                return enabled()
            end
            return enabled ~= false
        end
    end,
}

return { agentic, lualine, render_markdown, blink }
