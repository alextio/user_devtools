# alextio.user_devtools

An Ansible collection that installs developer tools for one user, without
sudo. Each tool comes from a pinned release file whose SHA-256 checksum the
role checks before installing it, and lands under `$HOME`.

## Platforms

- Debian 13 (trixie) and Ubuntu 24.04 (noble)
- macOS

On x86_64 and aarch64 (arm64).

## Install

```sh
ansible-galaxy collection install alextio.user_devtools
```

Or pin it in `requirements.yml`:

```yaml
collections:
  - name: alextio.user_devtools
    version: 0.1.0
```

Requires ansible-core 2.17 or newer.

## Use

Installing the collection copies every role, but a play runs only the
roles it names. Pick the ones you want:

```yaml
- name: Developer tools
  hosts: workstations
  roles:
    - role: alextio.user_devtools.gh
    - role: alextio.user_devtools.just
    - role: alextio.user_devtools.kubectl
    - role: alextio.user_devtools.helm
    - role: alextio.user_devtools.pre_commit
```

Run the play as the user who should get the tools, not as root: no role
needs `become`. Each role's variables are documented in its
`meta/argument_specs.yml` (Galaxy shows them on the role's page).

## Shell setup

Roles link commands into `~/.local/bin`. Roles that need more than a link
(`go`, `nodejs`, `pnpm`) write a file to `~/.config/shell.d/<role>.sh`.
The collection doesn't touch your rc files, so put these lines in your
`~/.bashrc` (or the equivalent for your shell):

```sh
[ -f /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion
export PATH="$HOME/.local/bin:$PATH"
for f in ~/.config/shell.d/*.sh; do [ -r "$f" ] && . "$f"; done; unset f
```

The first line loads bash completion, for the completion files the roles
install. The tests in `molecule/prepare.yml` use exactly these lines.

## Roles

| Role | Installs | How |
|------|----------|-----|
| `release_install` | Any pinned, checksum-verified release file; the other release roles use it | — |
| `argocd_cli` | The Argo CD CLI | release file |
| `bws` | The Bitwarden Secrets Manager CLI | release file |
| `gh` | The GitHub CLI, and optional extensions | release file |
| `go` | Go | release file |
| `helm` | Helm | release file |
| `just` | just | release file |
| `k9s` | k9s | release file |
| `kind` | kind | release file |
| `kubectl` | kubectl | release file |
| `orca` | The Orca server, optionally as a user service (Linux) | release file |
| `pnpm` | pnpm | release file |
| `tofu` | OpenTofu | release file |
| `uv` | uv | release file |
| `nodejs` | nvm, Node.js and optional global npm packages | nvm |
| `pi` | The Pi coding agent | npm, under `nodejs` |
| `t3code` | The T3 Code CLI, and optionally its server as a user service (Linux) | vendor install script |
| `claude_code` | Claude Code | vendor install script |
| `python` | A uv-managed Python as `python3` | uv |
| `ansible_core` | ansible-core | uv tool |
| `ansible_lint` | ansible-lint | uv tool |
| `molecule` | Molecule | uv tool |
| `pre_commit` | pre-commit | uv tool |

A role that needs another one pulls it in through `meta/main.yml` (the uv
tools need `uv`, `pi` needs `nodejs`), so you can list a role on its own.

## Defaults

Every default is as generic as possible. The collection holds two
opinions:

- **No sudo**, where the tool allows it: tools install per user,
  under `$HOME`.
- **Telemetry off**: each role sets the tool's opt-out switches in
  `<role>_privacy_env` (or a setting such as `go_telemetry`), and its test
  checks them. For a tool that sends none, the variable is `{}`. Set it to
  `{}` to leave a tool's telemetry on. For `claude_code`, note that
  `DISABLE_TELEMETRY` also turns off feature flags, so Remote Control can
  become unavailable.

Anything else that is a preference (extra packages, plugins, extensions)
defaults to empty. Services (`orca_service`, `t3code_service`) are off by
default and listen only on `127.0.0.1` when on.

## License

MIT. See [LICENSE](LICENSE).
