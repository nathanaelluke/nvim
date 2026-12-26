local map = vim.keymap.set

map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("x", ">", ">gv", { desc = "Indent selection" })
map("x", "<", "<gv", { desc = "Unindent selection" })

map({ "n", "x" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("n", "<leader>Y", '"+yy', { desc = "Yank line to clipboard" })

map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })

map("n", "<leader>d", function()
    vim.diagnostic.open_float(nil, { focus = false })
end, { desc = "Show diagnostics" })
map({ "n", "x" }, "<leader>ca", function()
    if #vim.lsp.get_clients({ bufnr = 0 }) == 0 then
        vim.notify(
            "No language server attached to this buffer",
            vim.log.levels.WARN
        )
        return
    end
    require("actions-preview").code_actions()
end, { desc = "Code actions" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })

map("n", "<leader>o", "<Cmd>Oil<CR>", { desc = "Open Oil" })
map("n", "<leader>e", "<Cmd>Yazi<CR>", { desc = "Open Yazi" })

local function telescope(key, picker, desc)
    map("n", key, "<Cmd>Telescope " .. picker .. "<CR>", { desc = desc })
end

telescope("grr", "lsp_references", "Find references")
telescope("<leader>ff", "find_files", "Find files")
telescope("<leader>fw", "live_grep", "Find text")
telescope("<leader>fr", "oldfiles", "Recent files")
telescope("<leader>fb", "buffers", "Find buffers")
telescope("<leader>fh", "help_tags", "Search help")
map(
    "n",
    "<leader>tw",
    "<Cmd>TelescopeThemePicker<CR>",
    { desc = "Choose theme" }
)

map("n", "L", "<Cmd>tabnext<CR>", { desc = "Next tab" })
map("n", "H", "<Cmd>tabprevious<CR>", { desc = "Previous tab" })
for i = 1, 4 do
    map("n", "<leader>" .. i, i .. "gt", { desc = "Go to tab " .. i })
end
map("n", "<leader>n", "<Cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<leader>D", "<Cmd>tab split<CR>", { desc = "Open buffer in new tab" })

map("n", "<leader>gg", "<Cmd>Neogit<CR>", { desc = "Open Neogit" })
map("n", "]g", function()
    require("gitsigns").nav_hunk("next")
end, { desc = "Next Git hunk" })
map("n", "[g", function()
    require("gitsigns").nav_hunk("prev")
end, { desc = "Previous Git hunk" })

vim.keymap.del("n", "<C-l>")
