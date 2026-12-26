return {
    "preservim/vim-lexical",
    ft = "markdown",
    config = function()
        local spell_dir = vim.fn.stdpath("config") .. "/spell"
        vim.fn.mkdir(spell_dir, "p")
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "markdown",
            callback = function()
                vim.fn["lexical#init"]({
                    spelllang = { "en_us" },
                    spellfile = { spell_dir .. "/en.utf-8.add" },
                })
            end,
        })
    end,
}
