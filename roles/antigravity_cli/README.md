# alextio.user_devtools.antigravity_cli

Install Google's Antigravity CLI (`agy`) from its release files.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/antigravity_cli/<version>` and puts
an `agy` wrapper in `~/.local/bin`. Uses
`alextio.user_devtools.release_install`.

The wrapper sets `AGY_CLI_DISABLE_AUTO_UPDATE=true`, so agy doesn't replace
the pinned binary. The role merges `enableTelemetry: false` into
`~/.gemini/antigravity-cli/settings.json` on every run. agy reads that key
only for API-key sessions: with a Google account login, telemetry is an
account setting, so turn it off in agy's `/settings`.

The vendor's install script also runs `agy install`, which edits rc files.
This role doesn't. Sign in by hand once per host: `agy login`.

## Requirements

- Linux (glibc) or macOS, on x86_64 or aarch64 (arm64).
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `antigravity_cli_version` | `"1.5.30-6546581994995712"` | Release to install, as `<version>-<build>` (the folder in the download URL). |
| `antigravity_cli_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `antigravity_cli_privacy_env` | `{}` | Environment agy always runs with, added to `AGY_CLI_DISABLE_AUTO_UPDATE`. agy reads no telemetry variable. |
| `antigravity_cli_privacy_settings` | `{"enableTelemetry": false}` | Keys merged into `~/.gemini/antigravity-cli/settings.json`. |

The full argument spec is in `meta/argument_specs.yml`.

To move to a new release, read `<version>-<build>` from the URL in the
vendor's manifest
(`https://antigravity-cli-auto-updater-974169037036.us-central1.run.app/manifests/linux_amd64.json`)
and run `just bump antigravity_cli <version>-<build>`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install agy and turn it on in T3 Code
  hosts: dev_servers
  roles:
    - role: alextio.user_devtools.antigravity_cli
    - role: alextio.user_devtools.t3code
      vars:
        t3code_provider_instances:
          antigravity:
            driver: antigravity
            enabled: true
            config: {authMethod: oauth-personal}
```

## License

MIT
