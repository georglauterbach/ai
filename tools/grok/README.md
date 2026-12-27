# [Grok Build](https://grok.com/product/build)

> [!NOTE]
>
> Grok Build was called Cursor before. The GUI still uses the directory `~/.cursor`, and its Debian package is still called `cursor`.

## Installation

- [`install.sh`](install.sh) installs the GUI (as root).
- [`install_cli.sh`](install_cli.sh) installs the TUI for the current user.

## Configuration Directory

> [!TIP]
>
> When using the GUI, you can also clone this repository into its user configuration directory `~/.cursor`. This allows you to mount the directory `~/.cursor` into a container and keep all rules and skills.

## Rules in the TUI

The TUI also reads `~/.claude/rules/`, but it ignores `paths` there and would load the rules for all languages in every session. If you use Claude Code as well, turn this off in `~/.grok/config.toml`:

```toml
[compat.claude]
rules = false
```

This also turns off `.claude/rules/` in projects. The generated `lang-*` skills only become available when the TUI touches a matching file; the model then decides whether to use them.

## Sandbox

If AppArmor blocks the sandbox, copy [`cursor-sandbox.apparmor`](cursor-sandbox.apparmor) to `/etc/apparmor.d/cursor-sandbox` and apply it with `sudo apparmor_parser -r /etc/apparmor.d/cursor-sandbox`.

> [!WARNING]
>
> The remote-server and CLI profiles attach to paths under `/home/*/`, so any local user can place a binary there that may then create user namespaces.
