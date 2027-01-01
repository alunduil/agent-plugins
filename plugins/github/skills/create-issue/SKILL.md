---
name: create-issue
description: File a new GitHub issue in the checked-out repo — search first for duplicate or adjacent issues to update or cite, detect the repo's issue template, then compose title, body, labels, and milestone in house style. Use when asked to file, create, open, report, or track an issue.
---

# Create issue

Search and inspect before composing.

## GitHub API budget

GraphQL is one ~5000-point hourly budget per account, shared by every
session and parallel agent; REST has its own. Once GraphQL runs out,
`gh auth status` misreports the token as invalid.

- Read through REST: the GitHub MCP server's issue and search tools,
  `gh search`, and `gh api` on REST endpoints. `gh issue
  list|view|status`, `gh label list`, and the MCP `list_issues` tool
  spend GraphQL.
- Write through the issue-write tool (`mcp__github__issue_write`,
  `mcp__github__add_issue_comment`) or `gh api` REST, in place of `gh
  issue create|edit|comment|reopen`.
- Only GraphQL handles blocked-by edges and Projects v2.

## Dedup pre-flight

Search open *and* closed issues; omitting `--state` covers both:

```bash
gh search issues "<keywords>" --repo <owner>/<repo> --limit 20
```

Read near-matches with `gh api repos/:owner/:repo/issues/<N>`. Decide:

- **Same outcome already open** — update the existing issue
  (`mcp__github__issue_write` with `method: update` for the body,
  `mcp__github__add_issue_comment` for new context).
- **Same outcome closed for stale reasons** — reopen it
  (`mcp__github__issue_write`, `method: update`, `state: open`) with a
  comment citing what changed.
- **Adjacent** (same area, different angle) — file new, cite the
  existing one in *Additional context*; consider a `link-issues` edge.
- **Partially covers** — narrow the new issue to the uncovered
  slice; cross-reference both ways.
- **Nothing close** — file new.

If torn, surface the call to the user.

## Detect repo conventions

```bash
ls .github/ISSUE_TEMPLATE/ 2>/dev/null

gh api 'repos/:owner/:repo/labels?per_page=100' --jq '.[].name'
gh api repos/:owner/:repo/milestones \
  --jq '.[] | "\(.number)\t\(.title)"'   # open only — can't assign a closed one
gh api 'repos/:owner/:repo/issues?per_page=5&state=all' \
  --jq '.[].title'                       # skim recent house style
```

If a template exists, read it and fill its fields into the body. It
encodes the project's required fields.

## Standard structure (no template)

- **Title** — a statement true when done, in active voice, naming the
  outcome. *"Profile writes persist across API restarts in
  Firestore"*, not *"Fix profile persistence"*.
- **Summary** — 1-2 sentences on what this delivers.
- **Motivation** — the problem, dependency, or opportunity that drives
  it. Cite the trigger (PR review, incident, related issue).
- **Scope** — concrete changes as bullets, specific enough to start
  without guessing.
- **Acceptance criteria** — measurable conditions as a `- [ ]` task
  list.
- **Additional context** — links, screenshots, or related issues, only
  when they help. Omit the section when empty.

Name every machine, repository, and date: a hostname in place of
"this host", `owner/repo#N` in place of "here", `2026-11-14` in place
of "today". The issue is read later, from another context.

## Collapsed evidence

Logs, trial results, long quotes, and other evidence a reader needs
only to check a claim go in a `<details>` block under the sentence
that cites the evidence, indented when that sentence is in a bullet.
The rule holds inside a template's fields
too. The `<summary>` names what the block holds.

```markdown
The hook rejects the call with the error below.

<details>
<summary>Hook error output</summary>

...

</details>
```

GitHub renders Markdown inside the block only when a blank line
follows `</summary>`.

## Labels and milestones

- Pick existing labels. If none fits, skip labels or raise the label
  question separately.
- Milestone: assign it if closing the issue moves one of the
  milestone's key results (its "As measured by" checklist). Otherwise
  leave it unset. Never use milestones as labels.
- Creating a new milestone → `plan-milestone` skill.
- Relating to other issues or PRs → `link-issues` skill, after submit.

## Submit

Filing creates shared state. When any choice is non-obvious (scope,
label call, dedup verdict), propose the body before submitting.

File with the issue-write tool (`mcp__github__issue_write`, `method:
create`), or `gh api repos/:owner/:repo/issues -f title=... -f
body=...`:

- `labels` — array of existing label names.
- `milestone` — the *number* from the listing above, not the title.

## Procedure

1. Search open and closed issues; decide update, reopen, new, or link.
2. Detect the template; without one, use the standard structure.
3. Fetch labels and milestones; pick the ones that fit or skip.
4. Compose; surface non-obvious choices.
5. Submit; capture the URL.
6. If related, apply cross-edges via `link-issues`.
