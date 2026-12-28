return {
    "aznhe21/actions-preview.nvim",
    lazy = true,
    dependencies = { "nvim-telescope/telescope.nvim" },
    opts = function()
        return {
            backend = { "telescope" },
            telescope = require("telescope.themes").get_dropdown({
                borderchars = {
                    prompt = { "─", "│", " ", "│", "┌", "┐", "│", "│" },
                    results = { "─", "│", "─", "│", "├", "┤", "┘", "└" },
                    preview = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
                },
            }),
        }
    end,
}
