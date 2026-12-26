local function close_oil()
    local original = vim.w.oil_original_buffer
    if
        not vim.w.is_oil_win
        and original == vim.w.oil_alpha_origin
        and original ~= nil
        and not vim.api.nvim_buf_is_valid(original)
    then
        require("alpha").start(false)
    else
        require("oil").close()
    end
end

return {
    "stevearc/oil.nvim",
    commit = "4111fbea7a68b1f64527f3e531f78be895b286ee",
    lazy = false,
    opts = {
        columns = {},
        keymaps = {
            ["q"] = { callback = close_oil, desc = "Close Oil" },
            ["<C-c>"] = { callback = close_oil, desc = "Close Oil" },
        },
        confirmation = {
            border = "single",
        },
    },
}
