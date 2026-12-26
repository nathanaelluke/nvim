return {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
        format_on_save = {
            timeout_ms = 500,
            lsp_format = "fallback",
        },
        formatters_by_ft = {
            javascript = { "prettier" },
            typescript = { "prettier" },
            javascriptreact = { "prettier" },
            typescriptreact = { "prettier" },
            svelte = { "prettier" },
            css = { "prettier" },
            html = { "prettier" },
            json = { "prettier" },
            yaml = { "prettier" },
            markdown = { "prettier_markdown" },
            graphql = { "prettier" },
            lua = { "stylua" },
            python = vim.fn.executable("black") == 1 and { "isort", "black" }
                or { "isort" },
            cpp = { "clang-format" },
            c = { "clang-format" },
        },
        formatters = {
            prettier_markdown = {
                inherit = "prettier",
                prepend_args = {
                    "--prose-wrap",
                    "always",
                    "--print-width",
                    "80",
                },
            },
        },
    },
}
