# alextio.user_devtools.claude_code

Install Claude Code.

Installs Claude Code with Anthropic's install script (the native binary,
which then keeps itself up to date) and writes `claude_code_privacy_env`
into the `env` of `~/.claude/settings.json`.

`DISABLE_TELEMETRY` also turns off feature flags, so Remote Control can
become unavailable. Set `claude_code_privacy_env: {}` to leave telemetry on.

## Requirements

- Linux or macOS, on an x86-64-v2 or arm64 CPU.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `claude_code_installer_url` | `"https://claude.ai/install.sh"` | Anthropic's install script. |
| `claude_code_privacy_env` | `{"DISABLE_TELEMETRY": "1", "DISABLE_ERROR_REPORTING": "1"}` | Telemetry switches for settings.json's env. Turns telemetry off; empty leaves it on. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install Claude Code
  hosts: workstations
  roles:
    - role: alextio.user_devtools.claude_code
```

## License

MIT
