local function load_project_session(choice)
    local persistence = require("persistence")
    vim.cmd("cd " .. vim.fn.fnameescape(choice))

    -- persistence.load() falls back to the branch-less session when the current
    -- git branch has none, so check both files before reporting "no session".
    local has_session = vim.fn.filereadable(persistence.current()) == 1
        or vim.fn.filereadable(persistence.current({ branch = false })) == 1

    if has_session then
        persistence.load()

        local bufs = vim.api.nvim_list_bufs()
        for i = #bufs, 1, -1 do
            local bufnr = bufs[i]
            if
                vim.api.nvim_buf_is_valid(bufnr)
                and vim.api.nvim_buf_get_name(bufnr) == ""
                and not vim.bo[bufnr].modified
                and vim.bo[bufnr].buftype == ""
            then
                pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
            end
        end
    else
        vim.notify("No saved persistence session for this project.", vim.log.levels.INFO)
    end
end

local function pick_project()
    -- project.nvim returns the oldest project first; list the most recent first.
    local projects = vim.fn.reverse(require("project_nvim").get_recent_projects())
    vim.ui.select(projects, { prompt = "Select Project:" }, function(choice)
        if choice then
            load_project_session(choice)
        end
    end)
end

return {
    -- Project detection (uses .git to identify projects)
    {
        "ahmedkhalf/project.nvim",
        opts = {
            detection_methods = { "pattern" },
            patterns = { ".git" },
            -- Restore session instead of opening file finder
            silent_chdir = true,
            manual_mode = true,
        },
        event = "VeryLazy",
        config = function(_, opts)
            require("project_nvim").setup(opts)

            -- Register the `:Telescope projects` extension once telescope loads,
            -- instead of forcing telescope itself to load at startup.
            LazyVim.on_load("telescope.nvim", function()
                require("telescope").load_extension("projects")
            end)
        end,
    },

    -- Make persistence.nvim restore session on project switch
    {
        "folke/persistence.nvim",
        keys = {
            { "<leader>fp", pick_project, desc = "Recent Projects (restore session)" },
        },
    },

    -- Add projects to the snacks dashboard (LazyVim v8+)
    {
        "folke/snacks.nvim",
        opts = function(_, opts)
            table.insert(opts.dashboard.preset.keys, 5, {
                icon = "󰣞 ",
                key = "p",
                desc = "Projects",
                action = pick_project,
            })
        end,
    },

    -- Keymap to open projects from anywhere
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "ahmedkhalf/project.nvim" },
        keys = {
            {
                "<leader>fP",
                "<cmd>Telescope projects<cr>",
                desc = "Recent Projects (find files)",
            },
        },
    },
}
