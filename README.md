# Agentic Development

This project contains rules, skills and general information about AI tools to efficiently and safely develop software with agents.

## Installation

[`install.sh`](./install.sh) installs all rules and skills for one tool. From the repository root directory, run the commands for the tools you use:

```bash
bash install.sh grok-build # Grok Build GUI
bash install.sh grok-tui   # Grok Build TUI
bash install.sh claude     # Claude Code
```

The rules in [`rules/`](./rules/) are written in the format of the Grok Build GUI and converted for the other tools:

|Tool|Rules that always apply|Rules for specific files (`lang-*`)|Skills|
|:-|:-|:-|:-|
|`grok-build`|links in `~/.cursor/rules/`|links in `~/.cursor/rules/`|links in `~/.cursor/skills/`|
|`grok-tui`|copies in `~/.grok/rules/`|generated skills in `~/.grok/skills/`|links in `~/.grok/skills/`|
|`claude`|copies in `~/.claude/rules/`|copies in `~/.claude/rules/`|links in `~/.claude/skills/`|

Run the script again after changing a rule to update the copies. Existing files that the script did not create are kept.

> [!NOTE]
>
> Grok Build was called Cursor before. The GUI still uses the directory `~/.cursor`, and its Debian package is still called `cursor`.

Shared rules (`core`, `style-ponytail`, `lang-*`) are committed in this repository. Company-specific `org-*.mdc` files are ignored (via [`.gitignore`](./.gitignore)) on purpose so `rules/` can hold local overlays without committing them; the script installs them as well. See [`AGENTS.md`](./AGENTS.md) for roles and precedence.

### Grok Build TUI

The TUI also reads `~/.claude/rules/`, but it ignores `paths` there and would load the rules for all languages in every session. If you use Claude Code as well, turn this off in `~/.grok/config.toml`:

```toml
[compat.claude]
rules = false
```

This also turns off `.claude/rules/` in projects. The generated `lang-*` skills only become available when the TUI touches a matching file; the model then decides whether to use them.

### Claude Code in the Cloud

Cloud sessions do not read the home directory of your machine. Add this setup script to your cloud environment instead:

```bash
#!/bin/bash
git clone --depth 1 https://github.com/georglauterbach/ai ~/.ai || exit 0
bash ~/.ai/install.sh claude || exit 0
```

This installs the skills too, so you do not need to upload them to claude.ai for these sessions.

## Tools

> [!TIP]
>
> When using the Grok Build GUI, you can also clone this repository into its user configuration directory `~/.cursor`. This allows you to mount the directory `~/.cursor` into a container and keep all rules and skills.

Additional information about tools can be found in [`tools/`](./tools/).
