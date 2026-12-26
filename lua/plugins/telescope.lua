return {
    "nvim-telescope/telescope.nvim",
    cmd = { "Telescope", "TelescopeThemePicker" },
    dependencies = { "nvim-lua/plenary.nvim" },
    init = function()
        local dir = vim.fn.argv(0)
        if vim.fn.argc() == 1 and vim.fn.isdirectory(dir) == 1 then
            dir = vim.fn.fnamemodify(dir, ":p")
            vim.api.nvim_create_autocmd("VimEnter", {
                once = true,
                callback = vim.schedule_wrap(function()
                    require("telescope.builtin").find_files({ cwd = dir })
                end),
            })
        end
    end,
    config = function()
        require("telescope").setup({
            defaults = {
                borderchars = {
                    "─",
                    "│",
                    "─",
                    "│",
                    "┌",
                    "┐",
                    "┘",
                    "└",
                },
                layout_strategy = "vertical",
                layout_config = {
                    width = 82,
                    height = 0.85,
                    preview_cutoff = 0,
                },
                mappings = { n = { q = "close" } },
            },
            pickers = {
                buffers = {
                    show_all_buffers = true,
                    sort_last_used = true,
                    mappings = { i = { ["<c-d>"] = "delete_buffer" } },
                },
            },
        })

        vim.api.nvim_create_user_command("TelescopeThemePicker", function()
            require("config.theme").pick()
        end, {})
    end,
}
