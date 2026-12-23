# Claude

## Desktop

[`install.sh`](install.sh) installs [Claude Desktop](https://code.claude.com/docs/en/desktop-linux) (as root).

## Claude Code in the Cloud

Cloud sessions do not read the home directory of your machine. Add this setup script to your cloud environment instead (cloud environment menu in the title bar of a session, then _Edit_):

```bash
#!/bin/bash
mkdir -p ~/.claude
[ -e ~/.claude/settings.json ] || cat > ~/.claude/settings.json <<'EOF'
{
  "deniedMcpServers": [
    { "serverName": "claude-artifacts" },
    { "serverName": "Claude_Docs" }
  ]
}
EOF
git clone --depth 1 https://github.com/georglauterbach/ai ~/.ai || exit 0
bash ~/.ai/install.sh claude || exit 0
```

The script runs when the container of a new session is built; existing sessions do not change. Its result is cached, so changes to this repository can take a while to show up. If the clone or the installation fails, the session starts anyway, but without (some of) the rules and skills.

- **Rules and skills**: The skills are installed too, so you do not need to upload them to claude.ai for these sessions.
- **Smaller starting context**: `deniedMcpServers` blocks two MCP servers whose tools and instructions otherwise take up roughly 7,000 to 9,000 tokens in every session. Claude can then neither publish artifacts nor use Claude Docs; remove the block if you need them. `permissions.deny` is not equivalent: it removes the tools, but not the instructions of the servers.

Run `/context` in a new session to check the result: the always-applied rules are listed under memory files, and the two servers are not listed.
