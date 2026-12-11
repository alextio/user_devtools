# alextio.user_devtools.uv

Install uv from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/uv/<version>` and puts `uv` and `uvx`
in `~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `uv_version` | `"0.13.13"` | uv release to install. |
| `uv_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `uv_privacy_env` | `{}` | Environment uv always runs with. Empty; uv has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install uv
  hosts: workstations
  roles:
    - role: alextio.user_devtools.uv
```

## License

MIT
