# GitLab Merge Request Operations

## CLI Fallback

When no `*gitlab*` MCP is available and `glab` is installed. When the default instance is not this host, pass the full URL `https://<host>/<project_path>` to `--repo` for `glab mr`, and `--hostname <host>` to `glab api`. GitLab names `mr_iid` as `iid`.

```bash
glab mr view <mr_iid> --repo <project_path> --comments
glab mr diff <mr_iid> --repo <project_path>
glab api --paginate "projects/<url-encoded-project_path>/merge_requests/<mr_iid>/discussions"
```

Some `glab` versions accept the MR URI in place of `<mr_iid> --repo ...`; you MAY use that when it works.

## Inline Threads

You MUST post only when the user explicitly asks. MCP tool names below omit the server's prefix (e.g., `gitlab_`).

1. Take `base_commit_sha`, `start_commit_sha`, `head_commit_sha` from the latest (first) entry of `list_merge_request_versions` (CLI: GET `projects/.../merge_requests/<mr_iid>/versions`).
2. `create_merge_request_thread` with `position` (CLI: POST `projects/.../merge_requests/<mr_iid>/discussions` with the same fields):

```json
{
  "position_type": "text",
  "base_sha": "<base_commit_sha>",
  "start_sha": "<start_commit_sha>",
  "head_sha": "<head_commit_sha>",
  "old_path": "<path in the old file>",
  "new_path": "<path in the new file>",
  "new_line": 42
}
```

- Added or modified line in the new file: set `new_line` (1-based, new file).
- Deleted line only: set `old_line` instead of `new_line`.
- Unknown line: `create_merge_request_note` (MR-level), or `glab mr note <mr_iid> --repo <project_path> --message "..."`. You MUST NOT guess a position.

You MUST keep each thread to one finding. Quote the behavior, not a lecture.
