# alextio.user_devtools.shellcheck

Install ShellCheck from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/shellcheck/<version>` and puts
`shellcheck` in `~/.local/bin`. Uses
`alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `shellcheck_version` | `"0.12.0"` | Release to install. |
| `shellcheck_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `shellcheck_privacy_env` | `{}` | Environment the commands always run with, to keep telemetry off. ShellCheck sends none. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install ShellCheck
  hosts: workstations
  roles:
    - role: alextio.user_devtools.shellcheck
```

## License

MIT
