# alextio.user_devtools.orca

Install the Orca server and optionally run it as a service.

Downloads the pinned release file for the host's platform, checks its
sha256, unpacks it under `~/.local/opt/orca/<version>` and puts an
`orca-ide` wrapper in `~/.local/bin`. Uses
`alextio.user_devtools.release_install`.

With `orca_service: true` it runs `orca-ide serve` as the systemd user
service `orca-server.service`, listening on `orca_bind:orca_port`
(`127.0.0.1:6768` by default), and prints a pairing link for Orca Mobile.

## Requirements

- Linux, on x86_64 or aarch64.
- For the service: lingering on for the user (`sudo loginctl enable-linger
  <user>`), so it keeps running after logout.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `orca_version` | `"1.4.287"` | Release to install. |
| `orca_sha256` | checksums of the pinned version | sha256 of the release file per `<system>_<architecture>`. |
| `orca_service` | `false` | Run orca-ide serve as a systemd user service. |
| `orca_bind` | `"127.0.0.1"` | Address the server listens on. |
| `orca_port` | `6768` | Port the server listens on. |
| `orca_pairing_address` | `"{{ orca_bind }}"` | Address put into the pairing link. |
| `orca_working_dir` | `"{{ ansible_facts['env']['HOME'] }}"` | Where terminals start. |
| `orca_pair` | `true` | Print a pairing link after the service step. |
| `orca_pair_rotate` | `false` | Replace an unused pairing link. |
| `orca_service_path_dirs` | `["{{ ansible_facts['env']['HOME'] }}/.local/bin"]` | Folders put first on the service's PATH. |
| `orca_privacy_env` | `{"DO_NOT_TRACK": "1", "ORCA_TELEMETRY_DISABLED": "1"}` | Telemetry switches for the orca-ide wrapper. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install the Orca server
  hosts: workstations
  roles:
    - role: alextio.user_devtools.orca
      vars:
        orca_service: true
```

## License

MIT
