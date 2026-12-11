# alextio.user_devtools.molecule

Install Molecule as a uv tool.

Installs Molecule with `uv tool install`, in its own virtual environment
under `~/.local/share/uv/tools`, and links its commands into `~/.local/bin`.

## Requirements

- Linux or macOS.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `molecule_version` | `"26.12.0"` | Release to install from PyPI. |
| `molecule_python` | `"3.13"` | Python version for the tool's environment. |
| `molecule_with` | `[]` | Extra packages for the same environment, such as a driver plugin. None by default. |
| `molecule_privacy_env` | `{}` | Environment for the install. Empty; the tool has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

- `alextio.user_devtools.uv`, pulled in through `meta/main.yml`.

## Example playbook

```yaml
- name: Install Molecule
  hosts: workstations
  roles:
    - role: alextio.user_devtools.molecule
      vars:
        molecule_with: ['molecule-plugins[docker]']
```

## License

MIT
