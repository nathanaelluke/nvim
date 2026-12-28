local dap = require("dap")
local ui = require("dapui")
local virtual_text = require("nvim-dap-virtual-text")
local utils = require("dap.utils")

local function is_executable(path)
    return vim.fn.filereadable(path) == 1 and vim.fn.executable(path) == 1
end

local function project_root()
    return vim.fs.root(
        0,
        { ".git", "CMakeLists.txt", "Makefile", "Cargo.toml" }
    ) or vim.fn.getcwd()
end

local function pick_executable()
    local root = project_root()
    local stem = vim.fn.expand("%:t:r")
    local project = vim.fs.basename(root)
    local build = root .. "/build/"
    local default = vim.fn.isdirectory(build) == 1 and build or root .. "/"

    for _, path in ipairs({
        build .. stem,
        build .. project,
        build .. "debug/" .. stem,
        build .. "Debug/" .. stem,
        root .. "/" .. stem,
        root .. "/bin/" .. stem,
        root .. "/out/" .. stem,
        root .. "/target/debug/" .. project,
        root .. "/a.out",
    }) do
        if is_executable(path) then
            default = path
            break
        end
    end

    local path = vim.fn.input("Executable: ", default, "file")
    if path == "" then
        return dap.ABORT
    end
    path = vim.fn.fnamemodify(vim.fs.normalize(path), ":p")
    if not is_executable(path) then
        vim.notify("Not executable: " .. path, vim.log.levels.WARN)
        return dap.ABORT
    end
    return path
end

dap.adapters.gdb = {
    type = "executable",
    command = "gdb",
    args = { "-q", "-iex", "set debuginfod enabled off", "--interpreter=dap" },
}

local launch = {
    name = "Launch",
    type = "gdb",
    request = "launch",
    program = pick_executable,
    cwd = project_root,
}

local with_args = vim.tbl_extend("force", launch, {
    name = "Launch with arguments",
})
setmetatable(with_args, {
    __call = function(config)
        local program = pick_executable()
        if program == dap.ABORT then
            return { program = dap.ABORT }
        end
        local args = vim.fn.input("Program arguments: ")
        return vim.tbl_extend("force", config, {
            program = program,
            args = args == "" and dap.ABORT or utils.splitstr(args),
        })
    end,
})

local configurations = {
    launch,
    with_args,
    {
        name = "Attach to process",
        type = "gdb",
        request = "attach",
        pid = utils.pick_process,
    },
}

for _, ft in ipairs({ "c", "cpp", "rust" }) do
    dap.configurations[ft] = configurations
end

ui.setup({
    controls = { enabled = false },
    layouts = {
        {
            position = "left",
            size = 40,
            elements = { "scopes", "breakpoints", "stacks", "watches" },
        },
    },
})
virtual_text.setup({ clear_on_continue = true })

dap.listeners.after.event_initialized["gdb-ui"] = function(session)
    session.on_close["gdb-ui"] = vim.schedule_wrap(function()
        if not dap.session() then
            ui.close()
            virtual_text.refresh()
        end
    end)
    ui.open()
end
