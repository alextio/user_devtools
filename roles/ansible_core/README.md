# alextio.user_devtools.ansible_core

Install ansible-core as a uv tool.

Installs ansible-core with `uv tool install`, in its own virtual environment
under `~/.local/share/uv/tools`, and links its commands into `~/.local/bin`.
Writes bash completion for the `ansible*` commands.

## Requirements

- Linux or macOS.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `ansible_core_version` | `"2.22.1"` | Release to install from PyPI. |
| `ansible_core_python` | `"3.13"` | Python version for the tool's environment. |
| `ansible_core_with` | `[]` | Extra packages for the same environment. None by default. |
| `ansible_core_privacy_env` | `{}` | Environment for the install. Empty; the tool has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

- `alextio.user_devtools.uv`, pulled in through `meta/main.yml`.

## Example playbook

```yaml
- name: Install ansible-core
  hosts: workstations
  roles:
    - role: alextio.user_devtools.ansible_core
      vars:
        ansible_core_with: [argcomplete]
```

## License

MIT
