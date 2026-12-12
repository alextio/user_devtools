# alextio.user_devtools.t3code

Install the T3 Code CLI and optionally run its server.

Installs the T3 Code CLI with its vendor install script into
`~/.local/opt/t3code`, and puts a `t3` wrapper in `~/.local/bin` that sets
`t3code_privacy_env`.

With `t3code_provider_instances` it turns on T3 Code's providers (the
agent CLIs it runs) by merging entries into `~/.t3/userdata/settings.json`,
the file the app's provider settings write. Signing in to each provider CLI
is still manual.

With `t3code_service: true` it runs the T3 Code server as a systemd user
service and prints a pairing link.

## Requirements

- Linux or macOS for the CLI.
- For the service: Linux, and lingering on for the user (`sudo loginctl
  enable-linger <user>`).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `t3code_version` | `"0.1.11"` | Release to install. |
| `t3code_service` | `false` | Run the server as a systemd user service. |
| `t3code_service_env` | `{}` | Entries for ~/.t3/service.env. |
| `t3code_provider_instances` | `{}` | Entries merged into `providerInstances` in ~/.t3/userdata/settings.json, by instance ID. |
| `t3code_pair` | `true` | Print a pairing link after the service step. |
| `t3code_pair_ttl` | `"10m"` | How long the pairing token lasts. |
| `t3code_pair_label` | `"{{ ansible_facts['hostname'] }} (Ansible)"` | Name shown in the server's connections list. |
| `t3code_pair_scopes` | `[]` | Scopes for the token; empty for t3's default. |
| `t3code_service_path_dirs` | `["{{ ansible_facts['env']['HOME'] }}/.local/bin"]` | Folders put first on the service's PATH. |
| `t3code_privacy_env` | `{"T3CODE_TELEMETRY_ENABLED": "false", "DO_NOT_TRACK": "1"}` | Telemetry switches for the wrapper and the service. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install the T3 Code CLI
  hosts: workstations
  roles:
    - role: alextio.user_devtools.t3code
      vars:
        t3code_service: true
        t3code_provider_instances:
          antigravity:
            driver: antigravity
            enabled: true
            config: {authMethod: oauth-personal}
```

## License

MIT
