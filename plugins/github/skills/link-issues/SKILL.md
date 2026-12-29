---
name: link-issues
description: Relate GitHub issues and PRs — pick the edge type (blocked-by via GraphQL, parent/sub-issue, Closes/Fixes in PR body, plain mention) and apply it. Use when asked to link, block, depend on, make a subtask of, or close-on-merge.
---

# Link issues

Pick the strongest relationship that is accurate.

## Decision tree

- **Closes / Fixes / Resolves #N in PR body** — auto-closes on merge.
  Default when a PR ends an issue.
- **blocked-by / blocks** — A can't proceed or ship until B lands.
  Both are peer-sized; B is *not* a piece of A. Surfaces in the
  dependency graph and gates closing.
- **parent / sub-issue** — A decomposes parent B's work. The sub
  wouldn't exist on its own; the parent isn't done until its subs
  are. Subs roll up into the parent's progress.
- **plain `#N` mention** — context only, no causal edge: discussion,
  prior art, "see also". Default when nothing stronger fits.

Choose between blocked-by and sub-issue by size: peer-sized →
blocked-by; smaller than the parent → sub-issue.

## How to apply each

### Closes / Fixes / Resolves

In the PR body or commit message:

```text
Closes #123
```

Same-repo number, or `owner/repo#123` cross-repo. Recognized verbs:
close, fix, resolve (any tense).

### blocked-by (GraphQL only — no `gh issue` flag, no REST)

Two round-trips minimum: GraphQL executes one operation per request
and `Mutation` doesn't expose `repository`, so query and mutation
can't share a document. Alias the lookup so both IDs return in one
call, costing one rate-limit point.

```bash
read A_ID B_ID <<<"$(gh api graphql \
  -F owner=OWNER -F repo=REPO -F a=<A> -F b=<B> \
  -f query='
    query($owner: String!, $repo: String!, $a: Int!, $b: Int!) {
      repository(owner: $owner, name: $repo) {
        a: issue(number: $a) { id }
        b: issue(number: $b) { id }
      }
    }' --jq '.data.repository | "\(.a.id) \(.b.id)"')"

gh api graphql -f a="$A_ID" -f b="$B_ID" -f query='
  mutation($a: ID!, $b: ID!) {
    addBlockedBy(input: { issueId: $a, blockingIssueId: $b }) {
      issue { number }
      blockingIssue { number }
    }
  }'
```

Cross-repo: put each alias on `repository`, so each issue selects its
own repo in the same query:

```graphql
a: repository(owner: $oA, name: $rA) { issue(number: $nA) { id } }
b: repository(owner: $oB, name: $rB) { issue(number: $nB) { id } }
```

Removal: `removeBlockedBy(input: { issueId, blockingIssueId })`.
Read: `Issue.blockedBy`, `Issue.blocking`, `Issue.issueDependenciesSummary`.
Pass `ID!` variables with `-f`; `-F` coerces values to Int or Bool.

### Parent / sub-issue

Use REST. `sub_issue_id` is the sub's **database id** (`.id` from the
REST issue endpoint), not its number or node id.

```bash
SUB_ID=$(gh api repos/OWNER/REPO/issues/<sub> --jq '.id')
gh api --method POST repos/OWNER/REPO/issues/<parent>/sub_issues \
  -F sub_issue_id="$SUB_ID"
```

Removal: `DELETE .../issues/<parent>/sub_issue` (singular) with the
same `sub_issue_id`. Reorder: `PATCH .../sub_issues/priority`.
Reparent: re-add with `-F replace_parent=true`. Read children:
`gh api repos/OWNER/REPO/issues/<parent>/sub_issues`. The MCP REST
tools `sub_issue_write` / `issue_read` (get_sub_issues) wrap the same
endpoints.

### Plain mention

Write `#123` in the body.

## Procedure

1. Read both issues to learn what each is *for*, beyond the user's
   framing.
2. Apply the strongest accurate edge using the size test: peer-sized
   → blocked-by; smaller than the parent → sub-issue; resolved by
   merge → Closes; otherwise → plain mention. If torn between two,
   surface the choice to the user.
3. Verify it reads back: `Issue.blockedBy` / `Issue.subIssues` for
   graph edges, the PR body for Closes.
4. A blocked-by edge on an issue in a milestone: place the blocker
   per the `plan-milestone` skill's *Blockers* section.
