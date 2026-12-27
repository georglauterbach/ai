# GitHub Pull Request Operations

## CLI Fallback

When no `*github*` MCP is available and `gh` is installed. `gh` accepts the PR URI; otherwise pass `--repo <owner>/<repo>`. For GitHub Enterprise, set `GH_HOST=<host>`, or pass `--repo <host>/<owner>/<repo>` to `gh pr` and `--hostname <host>` to `gh api`.

```bash
gh pr view <uri> --json title,body,baseRefName,headRefName,headRefOid,isDraft,url,comments
gh pr diff <uri>
gh api --paginate repos/<owner>/<repo>/pulls/<number>/reviews
```

Only GraphQL exposes whether a review thread is resolved; load threads with:

```bash
gh api graphql --paginate -F owner=<owner> -F repo=<repo> -F number=<number> -f query='
query($owner: String!, $repo: String!, $number: Int!, $endCursor: String) {
  repository(owner: $owner, name: $repo) {
    pullRequest(number: $number) {
      reviewThreads(first: 100, after: $endCursor) {
        pageInfo { hasNextPage endCursor }
        nodes { isResolved isOutdated path line comments(first: 100) { nodes { author { login } body } } }
      }
    }
  }
}'
```

## Inline Comments

You MUST post only when the user explicitly asks.

- Known line: create a pending or single review comment on `path` + `line` (1-based, new file) at `commit_id` = head SHA. Deleted line only: set `side=LEFT` and `line` to the line in the old file. You MUST NOT guess a position.
- Unknown line: `gh pr comment <uri> --body "..."` (request-level).

CLI inline example:

```bash
gh api repos/<owner>/<repo>/pulls/<number>/comments \
  -f body="..." -f path="<file>" -F line=42 -f side=RIGHT -f commit_id="<head_sha>"
```

You MUST keep each comment to one finding. Quote the behavior, not a lecture.
