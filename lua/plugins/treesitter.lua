return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(event)
                local ts = vim.treesitter
                local lang = ts.language.get_lang(event.match)
                if
                    lang
                    and not ts.highlighter.active[event.buf]
                    and ts.language.add(lang)
                    and ts.query.get(lang, "highlights")
                then
                    ts.start(event.buf, lang)
                end
            end,
        })
    end,
}
