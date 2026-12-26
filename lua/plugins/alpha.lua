return {
    "goolord/alpha-nvim",
    lazy = vim.fn.argc() > 0,
    cmd = { "Alpha", "AlphaRedraw", "AlphaRemap" },
    dependencies = {
        "echasnovski/mini.icons",
    },

    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")
        dashboard.section.header.val = {
            [[     _____                           ]],
            [[    |A .  | _____                    ]],
            [[    | /.\ ||A ^  | _____             ]],
            [[    |(_._)|| / \ ||A _  | _____      ]],
            [[    |  |  || \ / || ( ) ||A_ _ |     ]],
            [[    |____V||  .  ||(_'_)||( v )|     ]],
            [[           |____V||  |  || \ / |     ]],
            [[                  |____V||  .  |     ]],
            [[                         |____V|     ]],
            [[                                     ]],
        }

        dashboard.section.buttons.val = {
            dashboard.button("SPC y", "  > yazi"),
            dashboard.button("SPC f f", "  > find file"),
            dashboard.button("SPC f w", "  > find text"),
            dashboard.button("ZZ", "  > quit", ":q<CR>"),
        }

        dashboard.opts.opts.setup = function()
            vim.opt_local.fillchars:append({ eob = " " })
            vim.w.oil_alpha_origin = vim.api.nvim_get_current_buf()
        end
        alpha.setup(dashboard.opts)
    end,
}
