# alextio.user_devtools.kubectl

Install kubectl from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/kubectl/<version>` and puts `kubectl`
in `~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `kubectl_version` | `"1.37.3"` | Release to install. |
| `kubectl_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `kubectl_privacy_env` | `{}` | Environment the commands always run with, to keep telemetry off. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install kubectl
  hosts: workstations
  roles:
    - role: alextio.user_devtools.kubectl
```

## License

MIT
