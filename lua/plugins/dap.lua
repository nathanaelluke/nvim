local function key(suffix, action, desc)
    local callback = action
    if type(action) == "string" then
        callback = function()
            require("dap")[action]()
        end
    end
    return { "<leader>g" .. suffix, callback, desc = desc }
end

local function add_watch()
    local expr = vim.fn.input("Watch: ", vim.fn.expand("<cexpr>"))
    if expr ~= "" then
        require("dapui").elements.watches.add(expr)
    end
end

local function clear_watches()
    local watches = require("dapui").elements.watches
    for i = #watches.get(), 1, -1 do
        watches.remove(i)
    end
end

return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
        "theHamsta/nvim-dap-virtual-text",
    },
    cmd = { "DapContinue", "DapToggleBreakpoint", "DapNew", "DapToggleRepl" },
    keys = {
        key("b", "toggle_breakpoint", "Toggle breakpoint"),
        key("c", "continue", "Run or continue"),
        key("s", "step_over", "Step over"),
        key("i", "step_into", "Step into"),
        key("o", "step_out", "Step out"),
        key("p", "pause", "Pause program"),
        key("r", function()
            local dap = require("dap")
            local session = dap.session()
            if session and session.config.request == "attach" then
                vim.notify(
                    "Cannot restart an attached process",
                    vim.log.levels.WARN
                )
                return
            end
            dap.restart()
        end, "Restart program"),
        key("t", "disconnect", "End debug session"),
        key("u", function()
            require("dapui").toggle()
        end, "Toggle debug sidebar"),
        key("e", function()
            require("dapui").eval()
        end, "Evaluate expression"),
        key("w", add_watch, "Watch expression"),
        key("W", function()
            require("dapui").elements.watches.remove()
        end, "Remove last watch"),
        key("C", clear_watches, "Clear watches"),
        key("l", function()
            require("dapui").float_element("breakpoints", { enter = true })
        end, "List breakpoints"),
        key("k", function()
            require("dapui").float_element("stacks", { enter = true })
        end, "Show call stack"),
        key("R", function()
            require("dap").repl.toggle()
        end, "Toggle debug console"),
    },
    config = function()
        require("config.gdb")
    end,
}
