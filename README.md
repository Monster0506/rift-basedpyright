# Rift BasedPyright

Uses + configures an already installed BasedPyright for [rift](https://github.com/Monster0506/rift/).

Install with riftpm by adding `{ "Monster0506/rift-basedpyright" }` to `plugins.lua`, or clone into `$env:APPDATA/rift/plugins` or `~/.config/rift/plugins`.

## Options

| Option | Default | Meaning |
| --- | --- | --- |
| `command` | `"basedpyright-langserver"` | Language server executable. |
| `type_checking_mode` | `"standard"` | `off`, `basic`, `standard`, `strict`, `recommended` or `all`. A `typeCheckingMode` in `pyproject.toml` or `pyrightconfig.json` takes precedence. |

```lua
rift.plugin.config("rift-basedpyright", { type_checking_mode = "strict" })
```

Python buffers use 4-space indentation with spaces.
