# alextio.user_devtools.pi

Install the Pi coding agent under nvm's Node.js.

Installs the Pi coding agent as a global npm package under nvm's default
Node.js, after checking that Node.js is at least `pi_node_min_version`.

## Requirements

- Linux or macOS.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `pi_version` | `"1.6.0"` | Release from npm. |
| `pi_package` | `"@earendil-works/pi-coding-agent"` | npm package name. |
| `pi_node_min_version` | `"22.19.0"` | Lowest Node.js version pi runs on. |
| `pi_privacy_env` | `{}` | Environment for the install. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

- `alextio.user_devtools.nodejs`, pulled in through `meta/main.yml`.

## Example playbook

```yaml
- name: Install the Pi coding agent
  hosts: workstations
  roles:
    - role: alextio.user_devtools.pi
```

## License

MIT
