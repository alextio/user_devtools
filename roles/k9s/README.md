# alextio.user_devtools.k9s

Install k9s from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/k9s/<version>` and puts `k9s` in
`~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `k9s_version` | `"0.51.0"` | Release to install. |
| `k9s_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `k9s_privacy_env` | `{}` | Environment the commands always run with, to keep telemetry off. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install k9s
  hosts: workstations
  roles:
    - role: alextio.user_devtools.k9s
```

## License

MIT
