# alextio.user_devtools.argocd_cli

Install the Argo CD CLI from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/argocd/<version>` and puts `argocd`
in `~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `argocd_cli_version` | `"3.6.4"` | Release to install. |
| `argocd_cli_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `argocd_cli_privacy_env` | `{}` | Environment the commands always run with, to keep telemetry off. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install the Argo CD CLI
  hosts: workstations
  roles:
    - role: alextio.user_devtools.argocd_cli
```

## License

MIT
