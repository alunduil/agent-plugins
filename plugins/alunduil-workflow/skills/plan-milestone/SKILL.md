---
name: plan-milestone
description: Create, scope, assign, and close GitHub milestones as monthly OKRs written to Google's OKR playbook — one committed or aspirational objective per milestone, ranked by month, key results as an "As measured by" checklist scored 0.0–1.0. Use when adding a milestone, planning a month's objectives, writing or reviewing an objective and its key results, deciding whether work or a blocker belongs in one, or at month end after scoring. Never as labels.
---

# Plan milestone

A milestone is one objective. Its issues are the work; its key
results say whether the objective landed. Write and score them to
[Google's OKR
playbook](https://www.whatmatters.com/resources/google-okr-playbook).
[SOURCES.md](SOURCES.md) gives each rule's source or the reason it
departs; read it before changing a rule.

Milestones cover the Inbox repositories: every non-archived
repository with issues enabled owned by `alunduil`, `dungeon-studio`,
or `qua-world`. Their issues are tracked on the [Inbox project](https://github.com/users/alunduil/projects/3).

Objectives run on a monthly cycle:

- **Month start:** plan the month's objectives per *Planning a
  month*.
- **Each week:** check in on them with the `score-milestone` skill.
- **Month end:** grade them and reflect, per *Month end*.

The month prefix ranks objectives by priority: an earlier month ranks
higher. Work goes to the highest-ranked objective with an open,
unblocked issue. An objective ranked after the current month is a
candidate: its milestone holds the objective and its issues, and its
key results are written or rechecked when its month is planned.

## Shape

- **Title:** `YYYY-MM: <objective>` — e.g. `2026-11: Secrets resolve
  from 1Password on every host`. The month prefix ranks and filters;
  the objective reads in issue sidebars.
- **Due date:** last day of the ranked month. To move an objective to
  another month, change the month prefix and the due date on its
  canonical and every supporting milestone.
- **Description:**

  ```markdown
  <One or two present-tense sentences expanding the title's objective.>

  Type: committed | aspirational

  As measured by:

  - [ ] <measure> rises from <baseline> to <target>.
  - [ ] <measure> falls from <baseline> to <target> by <date>.

  Partial credit is the share of the distance covered from baseline to target.

  Baselines: <where and when each baseline was measured>

  Grading: <optional: commands, populations, and exclusions a grader needs>

  Non-goals: <optional, one line bounding scope>

  Exceptions: <optional, `<owner/repo#N>: <reason>` per unplaced blocker>
  ```

## Objectives across repositories

An objective with work in several repositories has one canonical
milestone and a supporting milestone in each other repository.

- **Canonical:** in the repository holding most of the work. It
  carries the full description, grades the objective, and counts
  toward velocity.
- **Supporting:** same title and due date. Its description links the
  canonical milestone, and its key results state what its
  repository contributes. Each states a measure, baseline, and
  target per *Writing key results*; together they cover the
  repository's part, not the whole objective. A contribution that
  only unblocks a canonical key result, such as a decision another
  repository builds on, is measured by the count it changes, such as
  rules decided:

  ```markdown
  Supports: <canonical milestone URL>

  As measured by:

  - [ ] <this repository's contribution> rises from <baseline> to <target>.

  <Partial credit and Baselines lines as in Shape>
  ```

The canonical key results grade the objective. A supporting
milestone's key results show whether its repository did its part.
Edit the canonical milestone first, then check each supporting one
still contributes to it. `milestone_drift` lists the supporting
milestones whose title or due date differ.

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

- Each states a measure, its baseline, and its target, so anyone can
  read its progress on any day: `<measure> rises from <baseline> to
  <target>`. Keep it to that one sentence, readable at a glance; put
  commands, populations, and exclusions on the `Grading:` line.
  `Baselines:` records where and when each baseline was measured. A
  finished document, a closed issue, or compliance inside
  a date window isn't a measure of progress; restate it as the count
  or rate it changes.
- Read each baseline from the repository that manages the thing,
  such as its Terraform, chezmoi source, or CI configuration, then
  confirm it on the live system.
- A verb like consult, help, analyse, or participate marks an
  activity; restate it as what the activity produces.
- Name the effect a user sees. A release, merge, or launch counts
  only as evidence of that effect.
- A grader scores it 0.0–1.0 at review without asking the author.
  Name each metric's population and window: all repositories or
  non-archived ones, all-time or this month.
  Partial credit is the share of the distance covered from baseline
  to target, held to 0.0–1.0, unless the milestone states another
  rule.
- Together they are sufficient: 1.0 on all of them means the
  objective landed. Add or rework key results, or narrow the
  objective, until that holds; a non-goal the objective still claims
  fails this test.
- Two to four per objective.
- Date a key result when its target has a date of its own, such as a
  release or a certificate renewal (`by 2026-11-14`). Otherwise it is
  due with the milestone.

## Committed or aspirational

Set the type when the objective's month is planned, and keep it
until month end. A candidate's type is provisional.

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

A key result whose path is unknown starts with a spike: an issue that
finds the path and ends by filing the work or recording why there is
none. Put that key result in an aspirational objective, or wait for
the spike's answer before committing to it.

Treat a milestone with no `Type:` line as committed.

## Blockers

Keep an issue's open blockers in its objective's milestones or in an
earlier-ranked one. The Inbox project's Blocked column ignores
milestones, so a blocker outside them hides the ranked work.

- **Filing a blocked-by edge** on an issue in a milestone: assign a
  blocker with no milestone to the objective's milestone in the
  blocker's repository.
- **Blocker in a repository without the objective:** create a
  supporting milestone there, with the key result the blocker moves
  once the objective's month is planned, or record it in the
  canonical milestone's `Exceptions:`.
- **Blocker ranked later under another objective:** move the blocker
  into this objective's milestones, or rank its objective earlier.
- **Blocker outside the Inbox repositories:** record it in
  `Exceptions:`.

## Velocity

Capacity counts distinct objectives across every Inbox repository,
since they share one person's time. A supporting milestone counts
toward its canonical one.

- The month's capacity is its throughput: the mean number of
  objectives closed per month over the last three months, or the
  months available if fewer, by the month in their titles in
  `inbox_objectives closed`.
- Committed objectives use most of the month's capacity, not all of
  it. Committed and aspirational objectives together need somewhat
  more than the month's capacity; if they fit, the aspirational ones
  are commitments in practice.
- Plan at most one more committed objective than last month, and
  only after a month where every committed objective scored 1.0.
- Aspirational objectives that keep scoring 1.0 are aimed too low;
  aim the next one further out.
- A repository with no ranked objective has no milestone.

## Assigning issues

An issue belongs in a milestone when closing it moves at least one
key result, or unblocks an issue that does. A candidate with no key
results yet takes the issues its objective needs. Leave an issue
unassigned otherwise.

Other groupings use other tools:

- Categorical tag (area, type, priority) → label.
- Ongoing planning across many issues → the [Inbox project](https://github.com/users/alunduil/projects/3).
- "See also" between two issues → `#N` mention or the `link-issues`
  skill.

## Faults

A fault that blocks ranked work and has been reported in two issues
is fixed in the capacity committed objectives leave free, ahead of the
next ranked issue, with no milestone. A fault that needs more than
that capacity, or returns after a fix, gets an objective stated as the
service level its users see, ranked like any other.

## Presenting milestones

Show a sweep, a month plan, or a month-end review as an OKR planning
session. Group milestones by month. For each one, list its objective,
its type, its key results, then its issues by title. An issue title
that doesn't read clearly in that list is a finding: propose a new
title.

## Planning a month

At the start of each month:

1. Run the velocity check, and size the month per *Velocity*.
2. Take the objectives carried from last month, then the
   highest-ranked candidates, until the plan meets *Velocity*. Move
   each taken objective to this month. A carried objective's `Scored`
   line keeps last month's score.
3. Set each objective's type, and write its key results or recheck
   existing ones, until they pass every test in *Writing the
   objective*, *Writing key results*, and *Committed or
   aspirational*.
4. Give each draft to a fresh subagent with the playbook's text and
   this skill's tests, and none of your reasoning. Ask it for every
   fault, citing the test or playbook passage it fails. Revise and
   repeat, up to three rounds. Stop sooner when a round finds more
   blocking faults than the one before: the revisions are adding
   text, not fixing it. Then show the user any faults left.
5. Show the month's plan to the user per *Presenting milestones*, and
   confirm it before writing it.

These tests apply to objectives planned into a month. For an
objective already running, point out where it falls short, and
propose a rewrite only when it carries into the next month.

## Month end

Run on the month's last day or after.

1. Move each later-ranked objective whose key results all reached
   their targets this month to this month. Then grade every
   objective titled with this month with the `score-milestone`
   skill.
2. List the open issues in the canonical and supporting milestones.
   Close the objective's milestones only when there are none.
   Otherwise leave them open with their issues in place, and carry
   the objective into next month's plan.
3. Show the user the review per *Presenting milestones*, with
   whether each objective's milestones close. Wait for a yes before
   closing.
4. Close the supporting milestones, then the canonical one.
5. Plan the next month.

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
         ($d | field("Type: (?<v>[A-Za-z]+)"; "committed") | ascii_downcase),
         ($d | field("(^|\\n)Scored (?<v>[0-9]+(\\.[0-9]+)?)"; "-"))]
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

milestone_get() {
  local re='^https://github\.com/([^/]+/[^/]+)/milestone/([0-9]+)$'
  gh api "$(sed -E "s#$re#repos/\\1/milestones/\\2#" <<<"$1")"
}

milestone_patch() {
  gh api -X PATCH "repos/:owner/:repo/milestones/$1" "${@:2}"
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
inbox_objectives closed  # velocity check: throughput and past scores
milestone_drift          # supporting milestones out of line

gh api repos/:owner/:repo/milestones \
  -f title='2026-11: <objective>' \
  -f due_on='2026-11-30T23:59:59Z' \
  -f description="$(cat description.md)"

# Edit a description
diff -u <(gh api repos/:owner/:repo/milestones/<num> --jq '.description') \
  last-written.md
milestone_patch <num> -f description="$(cat description.md)"

# Move to another month
milestone_patch <num> -f title='2026-12: <objective>' \
  -f due_on='2026-12-31T23:59:59Z'

milestone_patch <num> -f state=closed
```

Assign an issue with the issue-write tool (`mcp__github__issue_write`,
`method: create` or `update`), or with `gh api -X PATCH
repos/:owner/:repo/issues/<N> -F milestone=<num>`. Both take the
milestone *number*, not the title.

## Procedure

1. A new objective is a candidate unless the user asks for it this
   month. Ask the user which objectives it ranks between; its month
   follows from that, and its due date is that month's last day.
   Draft its title, objective, and provisional type, revise until
   they pass *Writing the objective*, and confirm with the user
   before creating it. Its key results wait for its month's plan.
2. An objective added to the current month needs its key results
   now, per *Planning a month* steps 3–5. If the month's plan already
   meets *Velocity*, surface that before creating it.
3. Assign issues per *Assigning issues*. Place their open blockers
   per *Blockers*.
4. Each week, check in with the `score-milestone` skill. Run the
   drift check after editing a canonical milestone.
5. At month end, follow *Month end*.
