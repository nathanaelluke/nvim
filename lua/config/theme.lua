local M = {}
local path = vim.fn.stdpath("data") .. "/current_theme.txt"

function M.load()
    local saved = vim.fn.filereadable(path) == 1
            and vim.fn.readfile(path, "", 2)
        or {}
    if saved[2] == "dark" or saved[2] == "light" then
        vim.o.background = saved[2]
    end
    if
        not saved[1]
        or saved[1] == ""
        or not pcall(vim.cmd.colorscheme, saved[1])
    then
        vim.cmd.colorscheme("gyokuro")
    end
end

local detected

local function variants()
    if not detected then
        require("lazy").load({
            plugins = {
                "neomodern.nvim",
                "koda.nvim",
                "vague.nvim",
                "mellow.nvim",
            },
        })
        detected = require("config.theme_variants").list()
    end
    local themes, index = {}, 1
    for i, theme in ipairs(detected) do
        local label = theme.name .. " (" .. theme.background .. ")"
        themes[i] = {
            value = theme.name,
            background = theme.background,
            display = label,
            ordinal = label,
        }
        if
            theme.name == vim.g.colors_name
            and theme.background == vim.o.background
        then
            index = i
        end
    end
    return themes, index
end

local function apply(name, bg)
    if name == vim.g.colors_name and bg == vim.o.background then
        return
    end
    vim.g.colors_name = nil
    vim.o.background = bg
    vim.cmd.colorscheme(name)
end

function M.pick()
    local actions = require("telescope.actions")
    local state = require("telescope.actions.state")
    local original, bg = vim.g.colors_name or "default", vim.o.background
    local themes, index = variants()
    local saved = false
    local buf = vim.api.nvim_get_current_buf()
    local lines = vim.api.nvim_buf_get_lines(
        buf,
        vim.fn.line("w0") - 1,
        vim.fn.line("w$"),
        false
    )
    local ft = vim.bo[buf].filetype

    require("telescope.pickers")
        .new({}, {
            prompt_title = "Change Colorscheme",
            finder = require("telescope.finders").new_table({
                results = themes,
                entry_maker = function(theme)
                    return theme
                end,
            }),
            default_selection_index = index,
            sorter = require("telescope.config").values.generic_sorter({}),
            previewer = require("telescope.previewers").new_buffer_previewer({
                get_buffer_by_name = function()
                    return "theme-preview"
                end,
                define_preview = function(self, entry)
                    apply(entry.value, entry.background)
                    if not self.state.bufname then
                        vim.api.nvim_buf_set_lines(
                            self.state.bufnr,
                            0,
                            -1,
                            false,
                            lines
                        )
                        require("telescope.previewers.utils").highlighter(
                            self.state.bufnr,
                            ft
                        )
                    end
                end,
            }),
            attach_mappings = function(prompt)
                vim.api.nvim_create_autocmd("BufWipeout", {
                    buffer = prompt,
                    once = true,
                    nested = true,
                    callback = function()
                        if not saved then
                            apply(original, bg)
                        end
                    end,
                })
                actions.select_default:replace(function()
                    local entry = state.get_selected_entry()
                    if not entry then
                        return
                    end
                    apply(entry.value, entry.background)
                    saved = vim.fn.writefile(
                        { entry.value, entry.background },
                        path
                    ) == 0
                    actions.close(prompt)
                end)
                return true
            end,
        })
        :find()
end

return M
