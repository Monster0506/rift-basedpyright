rift.lsp.register({
    language     = "python",
    command      = "basedpyright-langserver",
    args         = { "--stdio" },
    extensions   = { ".py" },
    root_markers = { "pyproject.toml", "setup.py", "setup.cfg", ".git", "requirements.txt", "uv.lock" },
    capabilities = { "definition", "references", "hover", "rename", "diagnostics", "code_actions" },
    initialization_options = {
        basedpyright = {
            typeCheckingMode = "standard",
        },
    },
})

rift.on("BufEnter", function(ev)
    if rift.get_filetype() == "python" then
        rift.set_option("tab_width", 4)
        rift.set_option("expand_tabs", true)
    end
end)
