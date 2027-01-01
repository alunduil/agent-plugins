---
name: plan-milestone
description: Create and scope GitHub milestones as monthly OKRs written to Google's OKR playbook, assign issues to them, and close them — one committed or aspirational objective per milestone, ranked by month. Use when adding a milestone, planning a month's objectives, ranking an objective, moving it to another month, choosing whether it is committed or aspirational, writing or reviewing the wording of an objective and its key results, deciding whether work or a blocker belongs in one, showing open milestones or a month's plan, or at month end to close the month's milestones and plan the next.
---

# Plan milestone

A milestone is one objective. Its issues are the work; its key
results say whether the objective was achieved. Write and score the
objective and its key results to [Google's OKR
playbook](https://www.whatmatters.com/resources/google-okr-playbook).
[SOURCES.md](SOURCES.md) gives each rule's source, or the reason it
departs from the sources; read it before changing a rule.

Milestones cover the Inbox repositories: every non-archived
repository with issues enabled that `alunduil`, `dungeon-studio`, or
`qua-world` owns. The
[Inbox project](https://github.com/users/alunduil/projects/3) tracks
their issues.

Objectives run on a monthly cycle:

- **Each week:** check in on them with the `score-milestone` skill.
- **Month end:** grade them and reflect, then plan the month after,
  per *Month end*.

The title's prefix ranks objectives by priority: an earlier month ranks
higher, and within a month committed objectives (`C`) rank above
aspirational ones (`U`), then by title. Work goes to the highest-ranked
objective with an open, unblocked issue. An objective whose month hasn't
been planned yet is a candidate: its milestones hold the objective and
its issues, and its key results are written or rechecked when its month
is planned. An objective moved to a month not yet planned becomes a
candidate and keeps its key results.

## Shape

- **Title:** `YYYY-MMT: <objective>`, where `T` is the type: `C` for
  committed, `U` for aspirational — e.g. `2026-11C: Secrets resolve
  from 1Password on every host`. The prefix ranks and filters, and the
  Inbox project's sort by milestone follows it; the objective shows in
  issue sidebars. A title with no type letter is committed.
- **Due date:** last day of the title month. To move an objective to
  another month, change the prefix's month and the due date on every
  milestone of the objective (see *Objectives across repositories*).
- **Description:**

  ```markdown
  <One or two present-tense sentences expanding the title's objective.>

  As measured by:

  - [ ] <measure> rises from <baseline> to <target>.
  - [ ] <measure> falls from <baseline> to <target> by <date>.

  Partial credit is the share of the distance covered from baseline to target.

  Baselines: <where and when each baseline was measured>

  Grading: <optional: commands, populations, windows, and exclusions a grader needs>

  Non-goals: <optional, one line bounding scope>

  Exceptions: <optional, `<owner/repo#N>: <reason>` per unplaced blocker>
  ```

## Objectives across repositories

An objective with work in several repositories has one canonical
milestone and a supporting milestone in each other repository.

- **Canonical:** in the repository holding most of the work. It
  carries the full description, and its key results grade the
  objective.
- **Supporting:** same title and due date. Its description links the
  canonical milestone, and its key results state what its repository
  contributes, per *Writing key results*; together they cover only that
  repository's part. Some contributions only unblock a canonical key
  result, such as a decision another repository builds on. For these,
  measure what the supporting milestone's repository delivers as a
  count, such as the number of rules decided. A supporting milestone's
  description:

  ```markdown
  Supports: <canonical milestone URL>

  As measured by:

  - [ ] <this repository's contribution> rises from <baseline> to <target>.

  <Partial credit, Baselines, and Grading lines as in Shape>
  ```

Edit the canonical milestone first, then run `milestone_drift` and
check that each supporting milestone still contributes to the
canonical one.

## Writing the objective

The objective states the outcome at month end.

- Fits in the title, and a rational observer can tell whether the
  objective was achieved.
- Aggressive yet realistic.
- Names a benefit to someone outside the work: the user at a host, a
  reader, a contributor. Test: could every key result score 1.0 with
  nobody better off? If so, reword the objective around the benefit.
- Starts from what that person needs. An objective reachable without
  changing current work is business as usual; reword it.
- Maintenance that takes a significant share of the month gets an
  objective too, stated as the service level users see, such as a
  certificate that never expires.

## Writing key results

Key results are measurable outcomes that prove the objective.

- Each states a measure, its baseline, and its target, so anyone can
  read its progress on any day: `<measure> rises from <baseline> to
  <target>`. Keep it to that one sentence, readable at a glance; put
  commands, populations, windows, and exclusions on the `Grading:`
  line.
- Read each baseline from the configuration that manages the measured
  system, such as its Terraform, chezmoi source, or CI workflow, then
  confirm it on the live system.
- A key result that uses a verb like consult, help, analyse, or
  participate, or names a finished document, a closed issue, or
  compliance inside a date window, describes an activity. Restate it
  as the count or rate it changes.
- Name the effect a user sees. A release, merge, or launch counts
  only as evidence of that effect.
- A grader scores each key result 0.0–1.0 at month end without
  asking the author. Partial credit is the share of the distance
  covered from baseline to target, held to 0.0–1.0, unless the
  milestone states another rule.
- Together they are sufficient: 1.0 on all of them means the
  objective was achieved. Add or rework key results, or narrow the
  objective, until that holds; a non-goal the objective still claims
  fails this test.
- Two to four per objective.
- Date a key result when its target has a date of its own, such as a
  release or a certificate renewal (`by 2026-11-14`). Otherwise it is
  due with the milestone.

## Committed or aspirational

When the objective's month is planned, set its type as the title
letter of every milestone of the objective, and keep it until month
end. A candidate's title carries its provisional type.

- **Committed:** delivered within the title month; other work moves
  to make room. Expected score 1.0. A lower score needs a postmortem
  and a one-line reason.
- **Aspirational:** the end state worth reaching, even without a
  clear path yet. Expected average around 0.7, with high variance.
  Test: does it meet or exceed what its users would ask for?
  Keep each of the canonical milestone's key results until that key
  result reaches 1.0. While any is below 1.0, leave the objective's
  milestones open and carry the objective into the next month.
  Dropping one for lack of progress hides a priority or capacity
  problem.

Choose the type by intent: committed when other work will move to
deliver 1.0, aspirational when the path or the capacity is unknown.
Marking a commitment aspirational lets it slip; marking an aspiration
committed displaces work that is committed.

A committed objective needs, in its milestones, at least one issue
driving each key result, and no issue with an open blocker that can't be
worked in the title month. Such a blocker is either outside the Inbox
repositories or recorded in the canonical milestone's `Exceptions:` per
*Blockers*. Until it meets both, file the missing issues or make it
aspirational. Apply this test at planning: a blocker found later leaves
the type as set until month end, and the next planning applies the test
again.

A key result whose path is unknown starts with a spike: an issue that
finds the path and ends by filing the work or recording why there is
none. Put that key result in an aspirational objective, or wait for
the spike's answer before committing to it.

## Blockers

Keep an issue's open blockers in its objective's milestones or in an
earlier-ranked one. The Inbox project's Blocked column ignores
milestones, so a blocker outside them hides the ranked work.

- **Filing a blocked-by edge** on an issue in a milestone: assign a
  blocker with no milestone to the objective's milestone in the
  blocker's repository.
- **Blocker in an Inbox repository with no milestone for the
  objective:** when the blocker can be worked in the objective's title
  month, create a supporting milestone in the blocker's repository and, when
  the objective's month is next planned, add a key result counting what that repository
  delivers, per *Objectives across repositories*. Otherwise record the
  blocker in the canonical milestone's `Exceptions:`.
- **Blocker ranked later under another objective:** move the blocker
  into this objective's milestones, or rank the blocker's objective
  earlier.
- **Blocker outside the Inbox repositories:** record it in the
  canonical milestone's `Exceptions:`.

## Velocity

Capacity counts distinct objectives across every Inbox repository,
since every repository shares one person's time. A supporting
milestone counts toward its canonical one.

- The month's capacity is the throughput of the three months before
  the one being planned, or of the months available if fewer: the
  mean number of objectives in `inbox_objectives closed` per title
  month, counting a month with none as 0.
- Plan as many committed objectives as were titled with the month
  before the one being planned, or one more when every one of them,
  open or closed, scored 1.0.
- Committed objectives use most of the month's capacity, within that
  limit. Plan committed and aspirational objectives that together
  exceed the month's capacity somewhat; if they fit, the aspirational
  ones are commitments in practice.
- Aspirational objectives that keep scoring 1.0 are aimed too low;
  set the next one's targets higher.

## Assigning issues

An issue belongs in a milestone when closing it moves at least one
key result, or unblocks an issue that does. A candidate with no key
results yet takes the issues its objective needs. Leave an issue
without a milestone otherwise.

Other groupings use other tools:

- Categorical tag (area, type, priority) → label.
- Ongoing planning across many issues → the [Inbox project](https://github.com/users/alunduil/projects/3).
- "See also" between two issues → `#N` mention or the `link-issues`
  skill.

## Faults

When a fault that blocks ranked work has been reported in two issues,
fix it ahead of the next ranked issue, in the capacity that committed
objectives leave free. Its issues take no milestone. A fault that
needs more than that capacity, or returns after a fix, gets an
objective stated as the service level its users see, ranked like any
other.

## Presenting milestones

When showing open milestones, a month's plan, or a month-end review,
group milestones by month. For each one, list its objective, its
type, its key results, then its issues by title. An issue title that
doesn't read clearly in that list is a finding: propose a new title.

## Planning a month

For the month being planned:

1. Run the velocity check in *Operations*, and size the month per
   *Velocity*.
2. Take the objectives carried from the month before the one being
   planned, then the highest-ranked candidates, until the plan meets
   *Velocity*. Move each taken objective to the month being planned.
3. Remove each key result marked `dropped` (its line ends
   `, dropped`, per the `score-milestone` skill). Set each objective's
   type, and write its key results or recheck existing ones, until
   they pass every test in *Writing the objective*, *Writing
   key results*, and *Committed or aspirational*.
4. Give each draft to a fresh subagent with the playbook's text and
   this skill's tests, and none of your reasoning. Ask it to list
   every failed test, citing the test or playbook passage. A failure
   is blocking when, until it is fixed, a grader can't score a key
   result or can't show the key results sufficient. Revise and
   repeat, up to three rounds. Stop sooner when a round finds more
   blocking failures than the round before. Then show the user any
   failures left.
5. Show the month's plan to the user per *Presenting milestones*, and
   confirm it before writing it.

When asked to review an objective whose month is already under way,
point out where the objective fails step 3's tests, and propose a
rewrite only when the objective carries into the next month.

## Month end

Run on the month's last day or after.

1. Move each candidate that has key results to the month being
   closed when all its key results reached their targets during that
   month. Then grade every objective titled with that month with the
   `score-milestone` skill.
2. For each objective titled with that month, list the open issues
   in its canonical and supporting milestones. Set aside each one that,
   per *Assigning issues*, moves only key results marked `dropped`, or
   unblocks only issues that do. The objective's milestones close when
   every open issue is set aside and every key result of the canonical
   milestone is at 1.0 or, for a committed objective, marked
   `dropped`. Otherwise they stay open with
   their other issues, and the objective carries into the plan for the
   month after the one being closed.
3. Show the user the review per *Presenting milestones*, with
   whether each objective's milestones close and which issues are set
   aside. Wait for a yes before removing an issue or closing a
   milestone.
4. Remove the set-aside issues from their milestones. For each
   objective whose milestones the user agreed to close, close its
   supporting milestones, then its canonical one.
5. Plan the month after the one being closed.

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
         ($d | field("^Supports: (?<v>https://github\\.com/[^/\\s]+/[^/\\s]+/milestone/[0-9]+)"; "-")),
         ((.title | capture("^[0-9]{4}-[0-9]{2}(?<v>[CU]):").v) // "C"
          | if . == "U" then "aspirational" else "committed" end),
         ([$d | scan("(?:^|\\n)(?:Scored|Rescored) ([0-9]+(?:\\.[0-9]+)?)")]
          | last // ["-"] | .[0])]
      | @tsv'
  done | sort
}

# Canonical milestones have no Supports: URL (column 3).
inbox_objectives() {
  inbox_milestones "$1" | awk -F'\t' '$3 == "-"'
}

inbox_supporting() {
  inbox_milestones "$1" | awk -F'\t' '$3 != "-"'
}

milestone_path() {
  local re='^https://github\.com/([^/]+/[^/]+)/milestone/([0-9]+)$'
  sed -E "s#$re#repos/\\1/milestones/\\2#" <<<"$1"
}

milestone_get() {
  gh api "$(milestone_path "$1")"
}

milestone_patch() {
  gh api -X PATCH "$(milestone_path "$1")" "${@:2}"
}

milestone_drift() {
  inbox_supporting open |
    while IFS=$'\t' read -r _ url canonical_url _; do
      canonical=$(milestone_get "$canonical_url")
      supporting=$(milestone_get "$url")
      for key in title due_on; do
        [[ $(jq -r ".$key" <<<"$supporting") == "$(jq -r ".$key" <<<"$canonical")" ]] ||
          echo "$url: $key differs from $canonical_url"
      done
    done
}

inbox_objectives open    # this month's objectives and the candidates
inbox_objectives closed  # velocity check: throughput
inbox_objectives all     # velocity check: committed scores of the month before the one being planned
milestone_drift          # supporting milestones whose title or due date differs

gh api repos/:owner/:repo/milestones \
  -f title='2026-11C: <objective>' \
  -f due_on='2026-11-30T23:59:59Z' \
  -f description="$(cat description.md)"

# Edit a description
diff -u <(milestone_get <milestone URL> | jq -r '.description') \
  last-written.md
milestone_patch <milestone URL> -f description="$(cat description.md)"

# Move to another month, or set the type letter at planning
milestone_patch <milestone URL> -f title='2026-12C: <objective>' \
  -f due_on='2026-12-31T23:59:59Z'

milestone_patch <milestone URL> -f state=closed
```

Assign an issue with the issue-write tool (`mcp__github__issue_write`,
`method: create` or `update`), or with `gh api -X PATCH
repos/:owner/:repo/issues/<N> -F milestone=<num>`. Both take the
milestone *number*, not the title.

## Procedure

1. A new objective is a candidate unless the user asks for it this
   month. Ask the user which objectives it ranks between; it takes
   the lower-ranked neighbour's month and due date. Ranked below every
   other objective, it takes the month after the latest month any open
   objective holds.
   Draft its title, objective, and provisional type, revise until
   they pass *Writing the objective*, and confirm with the user
   before creating it. Its key results wait for its month's plan.
2. An objective added to this month needs its key results now, per
   *Planning a month* steps 3–5. If the month's plan already holds the
   objectives *Velocity* allows, tell the user before creating it.
3. Assign issues per *Assigning issues*. Place their open blockers
   per *Blockers*.
4. Each week, check in with the `score-milestone` skill. Run
   `milestone_drift` after editing a canonical milestone.
5. At month end, follow *Month end*.
