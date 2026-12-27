# Agentic Development

This project contains rules, skills and general information about AI tools to efficiently and safely develop software with agents.

## Installation

[`install.sh`](./install.sh) installs all rules and skills for one tool. From the repository root directory, run the commands for the tools you use:

```bash
bash install.sh cursor # Grok Build GUI
bash install.sh grok   # Grok Build TUI
bash install.sh claude # Claude Code
```

The rules in [`rules/`](./rules/) are written in the format of the Grok Build GUI and converted for the other tools:

|Tool|Rules that always apply|Rules for specific files (`lang-*`)|Skills|
|:-|:-|:-|:-|
|`cursor`|links in `~/.cursor/rules/`|links in `~/.cursor/rules/`|links in `~/.cursor/skills/`|
|`grok`|copies in `~/.grok/rules/`|generated skills in `~/.grok/skills/`|links in `~/.grok/skills/`|
|`claude`|copies in `~/.claude/rules/`|copies in `~/.claude/rules/`|links in `~/.claude/skills/`|

Run the script again after changing or deleting a rule to update the copies. Existing files that the script did not create are kept.

Shared rules (`core`, `style-ponytail`, `lang-*`) are committed in this repository. Company-specific `org-*.mdc` files are ignored (via [`.gitignore`](./.gitignore)) on purpose so `rules/` can hold local overlays without committing them; the script installs them as well. See [`AGENTS.md`](./AGENTS.md) for roles and precedence.

## Tools

Documentation that is specific to one tool lives in [`tools/`](./tools/):

- [Claude](./tools/claude/README.md), including the setup for Claude Code in the cloud
- [Grok Build](./tools/grok/README.md), including a setting that the TUI needs when you also use Claude Code
