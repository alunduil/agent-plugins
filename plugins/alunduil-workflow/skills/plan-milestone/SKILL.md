---
name: plan-milestone
description: Create, scope, assign, and close GitHub milestones as monthly OKRs written to Google's OKR playbook — one committed or aspirational objective per milestone, ranked by month, key results as an "As measured by" checklist scored 0.0–1.0. Use when adding a milestone, writing or reviewing its objective and key results, deciding whether work or a blocker belongs in one, planning the next ranking, or closing one after it is scored. Never as labels.
---

# Plan milestone

A milestone is one objective. Its issues are the work; its key
results say whether the objective landed. Write and score them to
[Google's OKR
playbook](https://www.whatmatters.com/resources/google-okr-playbook).

Milestones cover the Inbox repositories: every non-archived
repository with issues enabled owned by `alunduil`, `dungeon-studio`,
or `qua-world`. Their issues are tracked on the [Inbox project](https://github.com/users/alunduil/projects/3).

The month prefix ranks objectives by priority: an earlier month ranks
higher. Work goes to the highest-ranked objective with an open,
unblocked issue. The objective is scored on the ranked month's last
day. Its milestones close after scoring, once they have no open
issues.

## Shape

- **Title:** `YYYY-MM: <objective>` — e.g. `2026-11: Secrets resolve
  from 1Password on every host`. The month prefix ranks and filters;
  the objective reads in issue sidebars.
- **Due date:** last day of the ranked month.
- **Description:**

  ```markdown
  <One or two present-tense sentences expanding the title's objective.>

  Type: committed | aspirational

  As measured by:

  - [ ] <key result> — deliverable
  - [ ] <key result> — observation

  Non-goals: <optional, one line bounding scope>

  Exceptions: <optional, `<owner/repo#N>: <reason>` per unplaced blocker>
  ```

## Objectives across repositories

An objective with work in several repositories has one canonical
milestone and a supporting milestone in each other repository.

- **Canonical:** in the repository holding most of the work. It
  carries the full description and is the one scored and counted.
- **Supporting:** same title and due date. Its description links the
  canonical milestone and copies each key result that its
  repository's issues move, word for word:

  ```markdown
  Supports: <canonical milestone URL>

  As measured by:

  - [ ] <key result copied from the canonical milestone>
  ```

Edit the canonical milestone first, then bring each supporting one
into line. `milestone_drift` lists the supporting milestones that
differ.

## Writing the objective

The objective states the outcome at review.

- Fits in the title, and a rational observer can tell whether it
  landed.
- Aggressive yet realistic.
- Names a benefit to someone outside the work: the user at a host, a
  reader, a contributor. Test: could every key result score 1.0 with
  nobody better off? If so, reword it around the benefit.
- Starts from what that person needs. An objective reachable without
  changing current work is business as usual; reword it around what
  its users want.
- Maintenance that takes a significant share of the month gets an
  objective too, stated as the service level users see, such as a
  certificate that never expires.

## Writing key results

Key results are measurable outcomes that prove the objective.

- Each states an outcome with its evidence: a command that passes, a
  count that hits a number, an observable state. A verb like
  consult, help, analyse, or participate marks an activity; restate
  it as what the activity produces.
- Name the effect a user sees. A release, merge, or launch counts
  only as evidence of that effect.
- A grader scores it 0.0–1.0 at review without asking the author.
  Name each metric's population and window: all repositories or
  non-archived ones, all-time or this month.
  Say how partial credit is counted when it isn't obvious: for
  example, 9 of 12 repositories scores 0.75.
- Together they are sufficient: 1.0 on all of them means the
  objective landed. Add or rework key results until that holds.
- Two to four per objective.
- Mark each one's kind. `deliverable`: closing issues finishes it.
  `observation`: it waits on a window or an event, such as every
  merge in a month, a certificate renewing, or an upstream release
  opening a PR.
- Rank an objective with an observation key result in the month its
  window or event ends; issue throughput can't pull it earlier.
- Date a key result that lands before the review (`by 2026-11-14`).
  Every key result due on the last day means the plan isn't real
  yet.

## Committed or aspirational

Set the type at creation and keep it.

- **Committed:** the ranked month will deliver it; other work moves
  to make room. Expected score 1.0. A lower score needs a postmortem
  and a one-line reason.
- **Aspirational:** the end state worth reaching, even without a
  clear path yet. Expected average around 0.7, with high variance.
  Test: does it meet or exceed what its users would ask for?
  Key results short of 1.0 stay on the list until they reach 1.0,
  carried into later milestones. Dropping one for lack of progress
  hides a priority or capacity problem.

Choose the type by intent: committed when other work will move to
deliver 1.0, aspirational when the path or the capacity is unknown.
Marking a commitment aspirational lets it slip; marking an aspiration
committed displaces work that is committed. A committed objective
also needs every key result to have at least one assigned issue
driving it, and no assigned issue with an open blocker outside the
Inbox repositories. Until it does, file the missing issues or make it
aspirational.

Treat a milestone with no `Type:` line as committed.

## Blockers

Keep an issue's open blockers in its objective's milestones or in an
earlier-ranked one. The Inbox project's Blocked column ignores
milestones, so a blocker outside them hides the ranked work.

- **Filing a blocked-by edge** on an issue in a milestone: assign a
  blocker with no milestone to the objective's milestone in the
  blocker's repository.
- **Blocker in a repository without the objective:** create a
  supporting milestone there with the key result the blocker moves,
  or record it in the canonical milestone's `Exceptions:`.
- **Blocker ranked later under another objective:** move the blocker
  into this objective's milestones, or rank its objective earlier.
- **Blocker outside the Inbox repositories:** record it in
  `Exceptions:`.

## Velocity

The limit counts distinct objectives across every Inbox repository,
since they share one person's capacity. A
supporting milestone counts toward its canonical one.

- Start at one committed objective per ranked month in total.
- Committed objectives use most of the month's capacity, not all of
  it. Committed and aspirational objectives together need somewhat
  more than the month's capacity; if they fit, the aspirational ones
  are commitments in practice.
- Size the next ranking from the closed history: each objective's
  type, score, and key-result kinds. Deliverable scores measure issue
  throughput; observation scores measure what the month allowed.
- Add a committed objective only after a ranked month where every
  committed objective scored 1.0.
- Aspirational objectives that keep scoring 1.0 are aimed too low;
  aim the next one further out.
- A repository with no ranked objective has no milestone.

## Assigning issues

An issue belongs in a milestone when closing it moves at least one
key result, or unblocks an issue that does. Leave it unassigned
otherwise.

Other groupings use other tools:

- Categorical tag (area, type, priority) → label.
- Ongoing planning across many issues → the [Inbox project](https://github.com/users/alunduil/projects/3).
- "See also" between two issues → `#N` mention or the `link-issues`
  skill.

## Closing at month end

1. Score the objective with the `score-milestone` skill.
2. List the open issues in the canonical and supporting milestones.
   Close the objective's milestones only when there are none.
   Otherwise leave them open with their issues in place, and score
   them again at each later month end.
3. Show the user the title, the open issues, and whether the
   milestones close. Wait for a yes before closing.
4. Close the supporting milestones, then the canonical one.

## Operations

A PATCH replaces the whole description. Before one, `diff -u` the
live description against the one Claude last wrote this session, or
against the new description when Claude hasn't written one. If they
differ, show the diff and ask: merge the edits in, overwrite, or stop.

```bash
inbox_repos() {
  for o in alunduil dungeon-studio qua-world; do
    gh api --paginate "users/$o/repos?per_page=100&type=owner" \
      --jq '.[] | select(.archived|not) | select(.has_issues) | .full_name'
  done
}

inbox_milestones() {
  inbox_repos | while read -r r; do
    gh api --paginate "repos/$r/milestones?state=$1&per_page=100" | jq -r '
      def field($re; $default): (capture($re).v) // $default;
      .[] | (.description // "") as $d
      | [.title, .html_url,
         ($d | field("^Supports: (?<v>\\S+)"; "-")),
         ($d | field("Type: (?<v>[a-z]+)"; "committed")),
         ($d | field("Scored (?<v>[0-9]+(\\.[0-9]+)?)"; "-"))]
      | @tsv'
  done | sort
}

inbox_objectives() {
  inbox_milestones "$1" | awk -F'\t' '$3 == "-"'
}

key_results() {
  jq -r '.description // ""' | tr -d '\r' |
    sed -nE 's/^- \[[ x]\] //; T; s/, [0-9]+(\.[0-9]+)?$//; p' | sort
}

milestone_get() {
  local re='^https://github\.com/([^/]+/[^/]+)/milestone/([0-9]+)$'
  gh api "$(sed -E "s#$re#repos/\\1/milestones/\\2#" <<<"$1")"
}

milestone_drift() {
  inbox_milestones open | awk -F'\t' '$3 != "-"' |
    while IFS=$'\t' read -r title url canonical_url _; do
      canonical=$(milestone_get "$canonical_url")
      supporting=$(milestone_get "$url")
      [[ $title == "$(jq -r .title <<<"$canonical")" ]] ||
        echo "$url: title differs from $canonical_url"
      comm -23 <(key_results <<<"$supporting") <(key_results <<<"$canonical") |
        sed "s#^#$url: key result not in canonical: #"
    done
}

inbox_objectives open    # velocity check
inbox_objectives closed  # past scores
milestone_drift          # supporting milestones out of line

gh api repos/:owner/:repo/milestones \
  -f title='2026-11: <objective>' \
  -f due_on='2026-11-30T23:59:59Z' \
  -f description="$(cat description.md)"

# Edit a description
diff -u <(gh api repos/:owner/:repo/milestones/<num> --jq '.description') \
  last-written.md
gh api -X PATCH repos/:owner/:repo/milestones/<num> \
  -f description="$(cat description.md)"

gh api -X PATCH repos/:owner/:repo/milestones/<num> -f state=closed
```

Assign an issue with the issue-write tool (`mcp__github__issue_write`,
`method: create` or `update`), or with `gh api -X PATCH
repos/:owner/:repo/issues/<N> -F milestone=<num>`. Both take the
milestone *number*, not the title.

## Procedure

1. Run the velocity check. If the ranked month already holds the
   velocity limit, surface that before creating another.
2. Draft title, objective, type, key results with their kinds, and
   due date. Revise until they pass every test in *Writing the
   objective*, *Writing key results*, and *Committed or
   aspirational*, then confirm with the user before creating.
3. Assign issues that move a key result. Place their open blockers
   per *Blockers*.
4. During the month, score progress weekly with the
   `score-milestone` skill. When a committed objective can no longer
   credibly reach 1.0 by its due date, tell the user that week with
   the options: move other work, or accept the miss and its
   postmortem. Run the drift check after editing a canonical
   milestone.
5. At month end, follow *Closing at month end*.
