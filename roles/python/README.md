# alextio.user_devtools.python

Install a uv-managed Python as python3.

Installs Python `python_version` with `uv python install --default`, which
links `python`, `python3` and `python3.X` into `~/.local/bin`.

## Requirements

- Linux or macOS.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `python_version` | `"3.13"` | Python version for uv python install. |
| `python_privacy_env` | `{}` | Empty; Python has no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

- `alextio.user_devtools.uv`, pulled in through `meta/main.yml`.

## Example playbook

```yaml
- name: Install Python
  hosts: workstations
  roles:
    - role: alextio.user_devtools.python
```

## License

MIT
