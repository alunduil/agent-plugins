---
name: create-pr
description: Open a GitHub PR with a tight body — why this change, what'll surprise the reviewer, how we know it's correct — or add a pull_request_template to a repo. Use when asked to open, create, or draft a pull request, compose or regenerate a PR description, or scaffold a repo's PR template. Follows the repo's merge method, composes the Summary/Gotchas/Verification structure, detects an existing template, and watches the PR until its checks pass and it merges cleanly.
---

# Create PR

Compose before opening. The repo's merge settings decide which text
`git log` keeps: the PR title and body, the branch's commit messages,
or both. Write that text for the reviewer first and the future
reader of `git log` second.

## GitHub API budget

GraphQL is one ~5000-point hourly budget per account, shared by every
session and parallel agent; REST has its own. Once GraphQL runs out,
`gh auth status` misreports the token as invalid.

- Read through REST: the GitHub MCP server's PR and search tools, `gh
  search`, and `gh api` on REST endpoints. `gh pr list|view|status`
  spend GraphQL.
- Write through the PR-write tools (`mcp__github__create_pull_request`,
  `mcp__github__update_pull_request`) or `gh api` REST, in place of
  `gh pr create|edit`.

## Pre-flight

```bash
branch=$(git branch --show-current)
# Existing PR for this branch?
gh api repos/:owner/:repo/pulls \
  --jq ".[] | select(.head.ref==\"$branch\") | {number, state, url}"
# Commits in this PR.
git log --oneline main..HEAD
# Iterating on an existing PR.
gh api repos/:owner/:repo/pulls/<N> --jq '{title, body}'
```

- Existing PR for the branch → iterate on it.
- Find the issue this resolves (branch name, commit trailers, the
  task). A PR that closes one carries `Closes #<N>` in the body.

## Merge method

Read the merge settings before composing:

```bash
gh api repos/:owner/:repo --jq '{allow_squash_merge, allow_merge_commit, allow_rebase_merge, squash_merge_commit_title, squash_merge_commit_message, merge_commit_title, merge_commit_message}'
```

Follow every case below whose method the repo allows. For a squash,
follow only the cases whose message setting matches. When the repo
allows more than one method, the **More than one method allowed**
case decides which cases apply and wins where those cases differ.
When proposing the PR, name the allowed methods and the text each one
keeps.

- **Squash, any message setting:** the squash commit's subject is the
  PR title, a space, and the PR number as `(#<N>)`. With
  `squash_merge_commit_title: COMMIT_OR_PR_TITLE`, a one-commit PR uses
  its commit's subject in place of the PR title. Write the PR title and the commit
  subjects to the repo's commit-subject convention.
- **Squash, `squash_merge_commit_message: PR_BODY`:** the PR body
  becomes the squash commit's body, and GitHub drops the branch's
  commit messages except their `Co-authored-by:` trailers.
  - The body states why and holds no separate commit-message or
    squash-message section.
  - Each review fix is a new commit.
  - Resolve a conflict by merging the base into the branch.
- **Squash, `squash_merge_commit_message: COMMIT_MESSAGES`:** the
  branch's commit messages become the squash commit's body. Write them
  to carry the why and any attribution trailers.
  - Each review fix is a new commit whose message states its why.
  - Resolve a conflict by merging the base into the branch.
- **Merge commits or rebase:** every branch commit lands on the base
  branch.
  - Give each commit a message that stands alone.
  - Combine, reorder, and reword the commits into their final form
    before the first push.
  - After the first push, each review fix is a new commit whose
    message states its why.
- **Merge commits:**
  - When `merge_commit_title` or `merge_commit_message` is
    `PR_TITLE`, the merge commit keeps the PR title: write it to the
    repo's commit-subject convention.
  - When `merge_commit_message` is `PR_BODY`, the merge commit keeps
    the PR body: write it as for a `PR_BODY` squash.
  - Resolve a conflict by merging the base into the branch.
- **Rebase:**
  - Make each commit pass the repo's checks.
  - Stop and ask the user on a conflict or on a pushed commit that
    fails the repo's checks: fixing either needs a rebase and a
    force-push.
- **More than one method allowed:** when the repo states a method,
  such as in its contributing guide or PR template, follow only that
  method's cases. Otherwise, where the allowed methods' cases differ:
  - Write the PR title and body as for a `PR_BODY` squash.
  - When rebase is allowed, stop and ask on a conflict in place of
    merging the base, and on a pushed commit that fails the repo's
    checks in place of pushing a fix.

## Detect repo template

```bash
ls .github/pull_request_template.md \
   .github/PULL_REQUEST_TEMPLATE.md \
   .github/PULL_REQUEST_TEMPLATE/ \
   docs/pull_request_template.md 2>/dev/null
```

Template present → fill its sections and keep its structure.
Absent → use the structure below.

## Body structure (no template)

Three short blocks. A reviewer should grasp all three in one read.
Any of the three that runs past a few lines is carrying detail the
diff already shows, or Verification detail that belongs in a
`<details>` block. Count only visible text: text inside a collapsed
`<details>` block doesn't count.

- **Summary** — *why this change.* Prose, 1-2 sentences leading with
  the user-visible outcome ("X now works"), not the diff ("set Y to
  Z"). Surface mechanism only when the choice isn't obvious. Link the
  issue; don't re-explain it.
  Bad: "Set `format_space \"#[bg=16]\"` in pair.kdl."
  Good: "Bar paints uniformly black across the format gap, closing the
  lighter strip from #68."
- **Gotchas** — *what'll surprise the reviewer.* A bullet per pointer:
  where to spend attention and why, not an exhaustive risk dump.
  Typical: off-diff state (a label/secret/setting changed remotely), a
  silent-failure mode, a non-obvious constraint, something that reads
  like a typo. Litmus: a gotcha completes "watch out — `___`", not "I
  chose `___` because `___`"; rationale goes to Summary or gets cut.
  Omit when nothing surprises.
  Bad: "Split into two workflows so each trigger is self-documenting."
  Good: "Labeling pins `.../autolabeler@<sha>`, a subpath of the same
  action — not a typo."
- **Verification** — *how we know it's correct.* A bullet per material
  check beyond CI, past tense ("ran X, confirmed Y"), stating its
  result in one line. Skip trivial steps. Omit the section when CI
  covers everything; unverified items go in Gotchas.

## Collapsed detail

Trial results, logs, long command output, and other detail a reviewer
reads only to check a result go in a `<details>` block. Put the block
under the line that states the result it supports, in Verification or
in any template section, and indent it when that line is a bullet. The
`<summary>` names what the block holds. Summary and Gotchas stay fully
visible.

```markdown
- Ran five rounds of the review-prose trial; every round flagged the
  stale comment.

  <details>
  <summary>Per-round trial results</summary>

  ...

  </details>
```

GitHub renders Markdown inside the block only when a blank line
follows `</summary>`.

## House rules

- **Draft only.** `draft: true`; the user promotes to ready.
- **Regenerate, don't append.** Adding commits to an open PR → rewrite
  the body from scratch for the new merge state and retitle when the
  outcome changed, via the PR-update tool
  (`mcp__github__update_pull_request`, or `gh api -X PATCH
  repos/:owner/:repo/pulls/<N>`). Appending each round drifts toward
  changelog narration. Before the update, `diff -u` the live title and
  body against the ones Claude last wrote this session, or against the
  new ones when Claude hasn't written any. If they differ, show the
  diff and ask: merge the edits in, overwrite, or stop.
- **Description, not comments.** Carry updates in the body, the single
  source of truth. Comment only to reply to an existing comment on that
  PR.
- **External repos use a different voice.** On a repo the user doesn't
  own, the description follows the user's voice guide for external
  posts when one is loaded (conversational, hedged, first-person) in
  place of the structured blocks above.

## Open the PR

Propose the body before submitting — a PR is shared state.

Push the branch, then open with the PR-create tool
(`mcp__github__create_pull_request`, or `gh api repos/:owner/:repo/pulls
-F draft=true`):

- `title` — imperative subject that names the outcome and parses on
  first read.
- `body` — the blocks above, then `Closes #<N>`, then any attribution
  line the session's instructions require.
- `head`, `base` — this branch and the repo's default branch; neither
  is inferred.
- `draft: true` — the `require-draft-pr` hook blocks the MCP call
  without it.

On a repo the user controls, assign the new PR to the authenticated
login:

```bash
gh api repos/:owner/:repo/issues/<PR#>/assignees \
  -f "assignees[]=$(gh api user --jq .login)" --jq '[.assignees[].login]'
```

Confirm the login appears in the output, because GitHub silently
ignores the request without push access.

## Watch until green

After every push to the PR, watch it until every check passes and it
merges cleanly with its base. Run the loop as a background Bash command
(`run_in_background: true`). Zero pending checks isn't green: right
after a push no check runs exist yet, and a conflicting PR fires no
`pull_request` workflows.

```bash
pr=<N>
api() { gh api "repos/:owner/:repo/$1" "${@:2}" 2>/dev/null; }
pending() {
  api "commits/$1/check-runs" --paginate \
    --jq '.check_runs[] | select(.status != "completed") | .name' &&
    api "commits/$1/status" --jq '.statuses[] | select(.state == "pending") | .context'
}
settled() {
  local runs waiting
  runs=$(api "actions/runs?head_sha=$1" --jq .total_count) && [ "$runs" -gt 0 ] &&
    waiting=$(pending "$1") && [ -z "$waiting" ]
}
wait_for_event() {
  gh event listen --resource "$1" --timeout 5m --event \
    com.github.pull_request.check_suite.status.changed.v1,com.github.pull_request.merge_conflict.v1 \
    >/dev/null 2>&1 || true
}

url=$(api "pulls/$pr" --jq .html_url)
result="timed out"
while [ "$SECONDS" -lt 3600 ]; do
  read -r sha mergeable state < <(api "pulls/$pr" \
    --jq '"\(.head.sha) \(.mergeable) \(.state)"')
  case "$state/$mergeable" in
    open/true) settled "$sha" && { result=settled; break; }; wait_for_event "$url" ;;
    open/false) result=conflict; break ;;
    open/* | /*) sleep 10 ;;
    *) result=$state; break ;;
  esac
done
echo "$result at $sha"
api "commits/$sha/check-runs" --paginate --jq '.check_runs[] | {id, name, conclusion, details_url}'
api "commits/$sha/status" --jq '.statuses[] | {context, state}'
```

Act on the result the loop prints:

- **`settled`** → green when every check run is `success`, `neutral`,
  or `skipped`, and every status is `success`. Advisory checks such as
  `codecov/patch` count. Fewer check runs than on the PR's previous
  head means workflows didn't fire: find out why before calling it
  green. A repo whose checks all run outside GitHub Actions never
  settles; read its checks directly. Fix any red check as below.
- **`conflict`** → follow the Merge method section's conflict rule.
  To merge the base, run `git fetch origin` and `git merge
  origin/<base>` on the branch, fix the conflicting files, run the
  repo's sensors, push, and watch again.
- **`closed`** → end the watch.
- **`timed out`** → stop and ask.

Fix a red check:

- Read the log. Actions check:
  `gh api repos/:owner/:repo/actions/jobs/<id>/logs | tail -200` (the
  check run's `id` is the job's). Other checks: read `details_url`.
- Fix the mechanism that made the check red: when a generator demands
  rows, fix the generator. Run the sensors, commit, push, regenerate
  the body if the outcome changed, and watch again. File what would
  have caught or prevented the failure, amending the issue that owns
  that automation.
- Cause outside the PR's scope → reshape the PR so it goes green.
  Failing that, end the watch and record the PR as blocked by the issue
  that fixes the cause.
- Red `renovate/*` PR → leave its branch to Renovate. Carry the update
  over on the session's own branch as a draft PR, and close the
  Renovate PR with "Superseded by #N".
- Stop and ask when the same check fails three times or the fix needs
  a decision.

Every fix lands as a new commit on a normal push, except where the
Merge method section says to stop and ask. The watch ends at green,
reported in one line; the user marks the PR ready and merges it.

## Scaffold a repo template

When asked to add a PR template to a repo, write
`.github/pull_request_template.md` — the same three blocks as
HTML-comment prompts the author fills in and deletes:

```markdown
## Summary

<!-- Why this change. Lead with the user-visible outcome, not the diff.
     Link the issue. -->

## Gotchas

<!-- One bullet per surprise: where to spend attention and why.
     Completes "watch out — ___", not "I chose ___ because ___".
     Delete this section if nothing surprises. -->

-

## Verification

<!-- One bullet per material check beyond CI, past tense, with its
     result in one line. Put trial results, logs, and long command
     output in a <details> block indented under the bullet. Give the
     block a <summary> naming its contents, and leave a blank line
     after </summary>.
     Delete this section if CI covers everything. -->

-
```

Commit and PR it like any change. Match the repo's existing casing if
it already uses `PULL_REQUEST_TEMPLATE.md` for other GitHub files.

## Procedure

1. Pre-flight: existing PR? what's in `main..HEAD`? which issue closes?
2. Read the merge settings; note which text the merge keeps.
3. Detect a repo template; fill it, else use the standard structure.
4. Compose the three blocks; surface non-obvious choices.
5. Open as a draft with `Closes #<N>`; capture the URL.
6. Assign the PR.
7. Watch until green; fix failures and resolve conflicts, stopping
   where the Merge method section says to; then watch again.
8. Iterating later → check the live title and body for edits, then
   regenerate the whole body and retitle if needed. Watch again after
   the push.
