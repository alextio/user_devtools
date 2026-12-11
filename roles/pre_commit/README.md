# alextio.user_devtools.pre_commit

Install pre-commit as a uv tool.

Installs pre-commit with `uv tool install`, in its own virtual environment
under `~/.local/share/uv/tools`, and links its commands into `~/.local/bin`.

## Requirements

- Linux or macOS.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `pre_commit_version` | `"4.7.0"` | Release to install from PyPI. |
| `pre_commit_with` | `[]` | Extra packages for the same environment. |
| `pre_commit_privacy_env` | `{}` | Environment for the install. Empty; the tool has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

- `alextio.user_devtools.uv`, pulled in through `meta/main.yml`.

## Example playbook

```yaml
- name: Install pre-commit
  hosts: workstations
  roles:
    - role: alextio.user_devtools.pre_commit
```

## License

MIT
