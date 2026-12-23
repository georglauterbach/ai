# agents - Agent Guide

This project contains rules, skills and general information about AI tools to efficiently and safely develop software with agents.

## Repository Layout

|Path|Purpose|
|:-|:-|
|`.github/`|GitHub-related content like CI/CD, issues, etc.|
|`cspell.config.yaml`|Spell-check configuration|
|`install.sh`|Installs rules and skills for Grok Build (GUI and TUI) and Claude Code|
|`README.md`|Project description|
|`rules/`|contains Agent "[rules](https://cursor.com/docs/rules)"|
|`skills/`|contains Agent "[skills](https://cursor.com/docs/skills)"|
|`tests/`|Tests for `install.sh`; run `bash tests/install.sh`|
|`tools/`|contains information about different tools (like the Grok Build CLI)|

## Rules

The `.mdc` files in [`rules/`](./rules/) are the only source; [`install.sh`](./install.sh) links them for the Grok Build GUI and converts them for the Grok Build TUI and Claude Code. It requires `globs` to be a plain comma-separated list. [`README.md`](./README.md#installation) carries the commands.

|File|Apply|Role|
|:-|:-|:-|
|`core.mdc`|always|Precedence, dialogue, language and security defaults|
|`style-ponytail.mdc`|always|Minimal diffs, YAGNI, no unrequested abstractions|
|`lang-python.mdc`|globs|Python idioms and tooling|
|`lang-rust.mdc`|globs|Rust idioms and tooling|
|`lang-shell.mdc`|globs|Shell idioms and tooling|
|`org-*.mdc`|local|Company overlays (not committed; see below)|

### Precedence

When rules conflict: **org / compliance → Ponytail → language rules → core**. See the Precedence section in `core.mdc`.

### Company overlays

Only rules explicitly allowlisted in [`.gitignore`](./.gitignore) are committed. Files matching `org-*.mdc` (for example `org-rohde_schwarz.mdc`) are expected to stay local when you install the rules. Do not add them to the allowlist unless they are intentionally shared.

## Skills

[`install.sh`](./install.sh) links the directories in [`skills/`](./skills/) for each tool; they need no conversion.

|Directory|When to use|
|:-|:-|
|`git-mr-review/`|Review a merge request or pull request from a URI|
|`project-audit/`|Audit a project for consistency, correctness, soundness and style problems|
