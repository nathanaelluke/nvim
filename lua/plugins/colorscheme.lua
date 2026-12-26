local function terminal_send(sequence)
    if vim.env.TMUX then
        sequence = "\027Ptmux;" .. sequence:gsub("\027", "\027\027") .. "\027\\"
    end
    vim.api.nvim_ui_send(sequence)
end

local function sync_terminal_background()
    local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
    if normal.bg then
        terminal_send(string.format("\027]11;#%06x\007", normal.bg))
    else
        terminal_send("\027]111\007")
    end
end

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", {
            undercurl = true,
            sp = "#ff0000",
        })
        vim.api.nvim_set_hl(0, "FloatBorder", { link = "Normal" })
        sync_terminal_background()
    end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
        terminal_send("\027]111\007")
    end,
})

vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    nested = true,
    callback = function()
        require("config.theme").load()
    end,
})

return {
    { "casedami/neomodern.nvim", commit = "d414695", lazy = true },
    {
        "oskarnurm/koda.nvim",
        version = "v2.12.0",
        lazy = true,
        opts = { auto = false },
    },
    { "vague2k/vague.nvim", lazy = true },
    { "mellow-theme/mellow.nvim", lazy = true },
}
