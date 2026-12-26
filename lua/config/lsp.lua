vim.lsp.config("clangd", {
    filetypes = { "c", "cpp" },
    root_markers = {
        { ".clangd", "compile_commands.json", "compile_flags.txt" },
        ".git",
        { ".clang-tidy", ".clang-format" },
    },
    cmd = { "clangd", "--background-index" },
})

vim.lsp.config("lua_ls", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = {
        ".luarc.json",
        ".luacheckrc",
        ".stylua.toml",
        "stylua.toml",
        ".git",
    },
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },
        },
    },
})

vim.lsp.enable({ "clangd", "lua_ls" })

vim.diagnostic.config({
    signs = false,
    underline = true,
    virtual_text = false,
})
