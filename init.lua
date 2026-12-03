local M = {}

M.api_level = 1
M.options = {
    command = {
        type = "string",
        default = "basedpyright-langserver",
        desc = "Language server executable",
    },
    type_checking_mode = {
        type = "enum",
        choices = { "off", "basic", "standard", "strict", "recommended", "all" },
        default = "standard",
        desc = "basedpyright typeCheckingMode; a pyproject.toml or pyrightconfig.json setting takes precedence",
    },
}

---@param buf Buf
local function python_indent(buf)
    buf:set_opt("tabwidth", 4)
    buf:set_opt("expandtabs", true)
end

---@param opts { command: string, type_checking_mode: "off"|"basic"|"standard"|"strict"|"recommended"|"all" }
function M.setup(opts)
    rift.lsp.register({
        language     = "python",
        command      = opts.command,
        args         = { "--stdio" },
        root_markers = { "pyproject.toml", "setup.py", "setup.cfg", ".git", "requirements.txt", "uv.lock" },
        capabilities = { "definition", "references", "hover", "rename", "diagnostics", "code_actions" },
    })

    -- basedpyright ignores initializationOptions. Rift does not answer
    -- workspace/configuration, so basedpyright reads the settings pushed here.
    rift.event.on("LspServerConnected", function(ev)
        ---@cast ev LspServerEvent
        if ev.language ~= "python" then return end
        local settings = { settings = { basedpyright = { typeCheckingMode = opts.type_checking_mode } } }
        for _, client in ipairs(rift.lsp.clients({ language = "python" })) do
            local _, err = rift.lsp.notify("workspace/didChangeConfiguration", settings, { client = client.id })
            if err then rift.notify("rift-basedpyright: " .. err, "warn") end
        end
    end)

    rift.event.on("BufOpen", function(ev)
        ---@cast ev BufOpenEvent
        if ev.filetype == "python" then python_indent(ev.buf) end
    end)
    rift.event.on("FileTypeSet", function(ev)
        ---@cast ev FileTypeSetEvent
        if ev.new == "python" then python_indent(ev.buf) end
    end)
end

return M
