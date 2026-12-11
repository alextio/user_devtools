# alextio.user_devtools.go

Install Go from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/go/<version>` and puts `go` and
`gofmt` in `~/.local/bin`. Uses `alextio.user_devtools.release_install`.

Writes `~/.config/shell.d/go.sh`, which appends the `go install` folder to
PATH, and sets Go's telemetry mode with `go telemetry`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `go_version` | `"1.27.4"` | Release to install. |
| `go_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `go_privacy_env` | `{}` | Environment the commands always run with, to keep telemetry off. |
| `go_telemetry` | `"off"` | Go's telemetry mode. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install Go
  hosts: workstations
  roles:
    - role: alextio.user_devtools.go
```

## License

MIT
