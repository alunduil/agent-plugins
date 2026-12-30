---
name: work-issue
description: Pick up an existing GitHub issue in the checked-out repo — implement from scratch or take over an in-flight PR. Use when asked to work, take, implement, fix, or close issue #N. Confirms relevance before coding (comments, recent commits, linked PRs and branches), surfaces a go/no-go on staleness, commits incrementally, then finishes the PR with the refactor and review-prose skills.
---

# Work issue

## Inspect

Read the issue with the GitHub MCP issue-read tool
(`mcp__github__issue_read`, `method: get`). It returns the body, labels,
and `closed_by_pull_requests`: the PRs declaring `Closes #N`, fork PRs
included, each resolved to `OPEN`/`CLOSED`/`MERGED`. An open one is a
takeover candidate. `references` holds at most five, so a `total_count`
above five means the list is partial. Without the MCP server, `gh api
repos/:owner/:repo/issues/<N>` returns the body and labels, and the PR
searches below find linked PRs.

Comments need a second call: `method: get_comments`, or `gh api
repos/:owner/:repo/issues/<N>/comments`.

Find unlinked work with a PR search (`mcp__github__search_pull_requests`
or `gh search prs`), one call per field — joining them with `OR` drops
a clause and reports no match:

- `repo:<owner>/<repo> <N> in:body`
- `repo:<owner>/<repo> <keywords> in:title,body`

From the MCP tool, ask for `fields: [number, title, state,
pull_request]`. `state` reads `closed` on a merged PR, so use
`pull_request.merged_at` to separate merged (scope already covered)
from abandoned.

List develop-flow branches with `gh`; the MCP server has no
equivalent:

```bash
gh issue develop <N> --list
```

Scan recent commits in the area:

- Path-scoped: `git log --oneline -- <path>` over files the issue names.
- Otherwise: `git log --oneline --since=<issue createdAt>` over the
  likely subsystem.

## Reproduce (bug-typed issues)

Attempt repro on the default branch before writing the fix:

- A confirmed repro becomes the failing test the fix has to flip.
- A failed repro is a staleness signal: the issue may be obsolete.
- If repro is hard because this code path has no harness, surface it.
  Land a tiny harness inline; file anything bigger separately and wait
  for direction.

## Staleness signals

Any one of these triggers a go/no-go before writing code:

- A commit since the issue was filed already implements or supersedes
  the change.
- A linked PR is already merged, so the issue should close.
- An *unlinked* merged PR covers the same scope (keyword or path
  search). Filers don't always cross-reference.
- The issue assumes tooling or files that have since been replaced or
  removed.
- The motivating dependency resolved differently (e.g. "waiting on
  upstream X" — X shipped via a different mechanism).
- A maintainer comment narrows or vetoes the original scope and the body
  wasn't updated.
- Repro fails on the default branch.
- The issue lacks enough detail to start without guessing.
- The issue's scope conflicts with an Accepted ADR.

An empty result counts as "no PR" only when the lookup succeeded; re-run
one that errored.

## Go/no-go format

Name (1) the signal, (2) where you saw it (file:line, SHA, comment URL),
(3) the proposed call: proceed as written / proceed with adjusted scope
/ close as obsolete / ask the filer.

Raise it in chat by default. Escalate to an issue comment when
durability matters: the filer isn't the user, work will pause waiting
on an answer, or the resolution is structural enough that future
readers need the context.

## Assignment

An assignee marks an item as in progress. On a repo the user doesn't
control, skip assignment.

If the issue or its open PR already has an assignee:

- Someone else: surface a go/no-go.
- The authenticated login: check the other worktrees in `git worktree
  list`. If one has the PR's branch checked out, or holds commits or
  uncommitted changes for the issue, surface a go/no-go naming it.
  Otherwise note in one line that no worktree holds it, and continue.

Before the first edit, assign the issue to the authenticated login. On a
takeover, assign the PR too:

```bash
gh api repos/:owner/:repo/issues/<N>/assignees \
  -f "assignees[]=$(gh api user --jq .login)" --jq '[.assignees[].login]'
```

`<N>` is the issue or PR number. Confirm the login appears in the
output, because GitHub silently ignores the request without push access.

If work stops with no open PR, unassign by adding `--method DELETE` to
the command.

## Working branch

Reuse existing context before creating a branch:

- Already on a petname worktree branch (HEAD matches `*/worktree/*` or
  CWD under `~/.local/share/git-worktrees/`): use it.
- Open PR taking the issue forward → takeover: `gh pr checkout <PR#>`.
- Linked branch but no PR yet: `gh issue develop --checkout <N>`
  checks it out.
- Nothing linked: `gh issue develop --checkout <N>` creates and links a
  branch.

## Finish the PR

Once the work is on the PR, run each skill below to its fixed point
before reporting the work done:

1. Run the `refactor` skill, where installed.
2. Run the `review-prose` skill, where installed. It runs second
   because refactoring changes the prose `review-prose` reads.
3. Push the skills' commits to the PR branch, then regenerate the PR
   title and body through the `create-pr` skill so the body states the
   merge state, not the skills' review rounds. Apply `review-prose`'s
   findings on the PR title and body while regenerating them, and show
   the user its findings on commit messages.

## Procedure

1. Inspect the issue, its comments, and linked branches and PRs.
2. For bug-typed issues, attempt repro.
3. Scan recent commits in the named area.
4. If any staleness signal fires, surface a go/no-go and stop.
5. Check for an existing assignee, then assign the issue.
6. State intent, pick the working branch, and proceed. Commit
   incrementally for multi-step work. Open a draft PR with `Closes #<N>`;
   on a takeover, push to the existing PR's branch instead.
7. Finish the PR with the `refactor` and `review-prose` skills.
