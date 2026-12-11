# alextio.user_devtools.ansible_lint

Install ansible-lint as a uv tool.

Installs ansible-lint with `uv tool install`, in its own virtual environment
under `~/.local/share/uv/tools`, and links its commands into `~/.local/bin`.

## Requirements

- Linux or macOS.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `ansible_lint_version` | `"26.11.1"` | Release to install from PyPI. |
| `ansible_lint_python` | `"3.13"` | Python version for the tool's environment. |
| `ansible_lint_with` | `[]` | Extra packages for the same environment. |
| `ansible_lint_privacy_env` | `{}` | Environment for the install. Empty; the tool has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

- `alextio.user_devtools.uv`, pulled in through `meta/main.yml`.

## Example playbook

```yaml
- name: Install ansible-lint
  hosts: workstations
  roles:
    - role: alextio.user_devtools.ansible_lint
```

## License

MIT
