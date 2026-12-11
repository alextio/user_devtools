# alextio.user_devtools.nodejs

Install nvm, Node.js and global npm packages.

Installs nvm from its pinned, checksum-verified install script (without
touching rc files), the Node.js versions in `nodejs_versions` and the global
npm packages in `nodejs_npm_packages`. Writes `~/.config/shell.d/nvm.sh`,
which loads nvm in interactive shells.

## Requirements

- Linux or macOS, with `bash`, `curl` and `git`.
- No `become`: run the play as the user who gets the tool.

## Role variables

| Variable | Default | Description |
|----------|---------|-------------|
| `nodejs_nvm_version` | `"0.40.3"` | nvm release. |
| `nodejs_nvm_sha256` | checksums of the pinned version | sha256 of nvm's install.sh, under the key any. |
| `nodejs_versions` | `["lts/*"]` | Node.js versions for nvm install. |
| `nodejs_default_version` | `"lts/*"` | nvm's default alias. |
| `nodejs_npm_packages` | `[]` | Global npm packages for the default Node.js. None by default. |
| `nodejs_privacy_env` | `{}` | Empty; Node.js and npm have no telemetry. |

The full argument spec is in `meta/argument_specs.yml`.

## Dependencies

None.

## Example playbook

```yaml
- name: Install nvm, Node.js and global npm packages
  hosts: workstations
  roles:
    - role: alextio.user_devtools.nodejs
      vars:
        nodejs_npm_packages: [typescript]
```

## License

MIT
