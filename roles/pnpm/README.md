# alextio.user_devtools.pnpm

Install pnpm from its standalone release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/pnpm/<version>` and puts `pnpm` in
`~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

Writes `~/.config/shell.d/pnpm.sh`, which sets `PNPM_HOME` and puts its
`bin` folder on PATH for global packages.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `pnpm_version` | `"12.26.0"` | pnpm release to install. |
| `pnpm_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `pnpm_home` | `"{{ ansible_facts['env']['HOME'] }}/.local/share/pnpm"` | PNPM_HOME, where global packages go. |
| `pnpm_privacy_env` | `{}` | Environment pnpm always runs with. Empty; pnpm has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install pnpm
  hosts: workstations
  roles:
    - role: alextio.user_devtools.pnpm
```

## License

MIT
