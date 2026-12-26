local function terminal_cell_size()
    if vim.fn.has("linux") == 0 then
        return
    end

    local ffi = require("ffi")
    ffi.cdef("int ioctl(int fd, unsigned long request, ...);")

    local tty = vim.uv.fs_open("/dev/tty", "r", 0)
    if not tty then
        return
    end

    local size = ffi.new("unsigned short[4]")
    local result = ffi.C.ioctl(tty, 0x5413, size)
    vim.uv.fs_close(tty)

    if
        result == 0
        and size[0] > 0
        and size[1] > 0
        and size[2] >= size[1]
        and size[3] >= size[0]
    then
        return math.floor(size[2] / size[1]), math.floor(size[3] / size[0])
    end
end

return {
    "techwizrd/render-latex.nvim",
    ft = "markdown",

    opts = {
        conceal = true,

        render = {
            preset = "match_text",
            match_text_size = true,
            text_scale = 0.5,

            scale = 1.5,

            padding = 4,

            equation_labels = "right",
            equation_label_format = "(%d)",

            inline = "conceal",
            inline_symbols = true,

            live_preview = true,
            hide_on_cmdline = false,

            background = "transparent",
        },

        image = {
            backend = "kitty",
            cell_width_px = 20,
            cell_height_px = 50,
        },
    },

    config = function(_, opts)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "markdown",
            callback = function()
                vim.opt_local.conceallevel = 2
                vim.opt_local.concealcursor = "nc"
            end,
        })

        local latex = require("render_latex")

        local cell_width, cell_height = terminal_cell_size()
        local has_cell_size = cell_width ~= nil and cell_height ~= nil
        if has_cell_size then
            opts.image.cell_width_px = cell_width
            opts.image.cell_height_px = cell_height
        end

        local kitty = require("render_latex.image_backends.kitty")
        local set_image = kitty.set
        kitty.set = function(data_or_id, placement)
            local geometry = {
                row = placement.row,
                col = placement.col,
                zindex = placement.zindex,
            }
            if not has_cell_size then
                geometry.height = placement.height
            end
            return set_image(data_or_id, geometry)
        end

        latex.setup(opts)

        vim.api.nvim_clear_autocmds({
            group = "render-latex",
            event = "FocusLost",
        })

        local renderer = require("render_latex.renderer")
        local sources = require("render_latex.sources")
        local util = require("render_latex.util")
        vim.api.nvim_create_autocmd("VimResized", {
            group = "render-latex",
            callback = function()
                renderer.hide_visible()
                local queued = {}
                for _, winid in ipairs(util.current_tab_normal_wins()) do
                    local bufnr = vim.api.nvim_win_get_buf(winid)
                    if not queued[bufnr] and sources.supports(bufnr) then
                        queued[bufnr] = true
                        renderer.queue(bufnr)
                    end
                end
            end,
        })

        latex.register_source({
            name = "markdown-centered",
            incremental = true,
            inline = true,

            attach = function(bufnr)
                return vim.bo[bufnr].filetype == "markdown"
            end,

            display_equations = function(bufnr)
                return require("render_latex.detect").scan(bufnr)
            end,

            image_bounds = function(_, _, window, position)
                return {
                    start_col = position.col,
                    width = math.min(window.width, 80),
                }
            end,
        })
    end,
}
