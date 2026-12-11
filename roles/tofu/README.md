# alextio.user_devtools.tofu

Install OpenTofu from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/tofu/<version>` and puts `tofu` in
`~/.local/bin`. Uses `alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `tofu_version` | `"1.13.11"` | Release to install. |
| `tofu_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `tofu_privacy_env` | `{}` | Environment the commands always run with, to keep telemetry off. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install OpenTofu
  hosts: workstations
  roles:
    - role: alextio.user_devtools.tofu
```

## License

MIT
