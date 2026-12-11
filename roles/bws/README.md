# alextio.user_devtools.bws

Install the Bitwarden Secrets Manager CLI.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/bws/<version>` and puts `bws` in
`~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `bws_version` | `"2.1.0"` | Release to install. |
| `bws_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `bws_privacy_env` | `{}` | Environment bws always runs with. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install the Bitwarden Secrets Manager CLI
  hosts: workstations
  roles:
    - role: alextio.user_devtools.bws
```

## License

MIT
