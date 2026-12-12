# alextio.user_devtools.gh

Install the GitHub CLI from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/gh/<version>` and puts `gh` in
`~/.local/bin` with bash completion. Uses
`alextio.user_devtools.release_install`.

Installs and upgrades the extensions in `gh_extensions` once gh is logged in
(`gh auth login`); until then it skips them with a message.

## Requirements

- Linux or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `gh_version` | `"2.106.1"` | Release to install. |
| `gh_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `gh_privacy_env` | `{"GH_TELEMETRY": "disabled", "DO_NOT_TRACK": "1"}` | Environment the commands always run with, to keep telemetry off. |
| `gh_extensions` | `[]` | Extensions (owner/repo) to install and keep up to date. None by default. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install the GitHub CLI
  hosts: workstations
  roles:
    - role: alextio.user_devtools.gh
      vars:
        gh_extensions: [dlvhdr/gh-dash]
```

## License

MIT
