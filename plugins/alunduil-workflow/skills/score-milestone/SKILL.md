---
name: score-milestone
description: Score a `YYYY-MM` GitHub milestone's key results 0.0–1.0 against each one's own check, and record the scores once the user confirms. Runs a weekly check-in that writes nothing, and grades the objective after the due date. Use when asked to score, grade, review, or check in on a milestone, check progress on its key results, or record a month-end result.
---

# Score milestone

A milestone titled `YYYY-MM: <objective>` holds one objective. Its
description lists the key results that measure it:

```markdown
Type: committed | aspirational

As measured by:

- [ ] <measure> rises from <baseline> to <target>. — 0.4
- [x] <measure> falls from <baseline> to <target>. — 1.0
```

Treat a milestone with no `Type:` line as committed. A key result
written before kinds were dropped ends `— deliverable` or
`— observation`; keep the kind and append the score after it:
`— deliverable, 1.0`.

Each key result is a measure with a baseline and a target, scored
0.0–1.0.
Issues are the work that moves a key result. Score every key result
from its own check, whatever state its issues are in.

[plan-milestone's SOURCES.md](../plan-milestone/SOURCES.md) gives
each rule's source or the reason it departs.

## Find the milestones

The user gives a milestone URL or title. Search for a title across
the repositories owned by `alunduil`, `dungeon-studio`, and
`qua-world`. For a weekly check-in or a month-end grade with no
milestone named, take every open objective titled with the current
month from plan-milestone's `inbox_objectives open`.

- List an owner's repositories: `gh api --paginate
  "users/<owner>/repos?per_page=100&type=owner"`. Skip archived
  repositories and those with issues disabled.
- List a repository's milestones: `gh api --paginate
  "repos/<owner>/<repo>/milestones?state=all&per_page=100"`.

A description starting `Supports: <URL>` marks a supporting milestone,
and the URL names its canonical milestone. The canonical milestone's
key results grade the objective. Its supporting milestones share its
title, name it in their `Supports:` line, and hold key results for
their own repository's contribution; score those too, but leave them
out of the objective's score.

## Gather evidence

For each key result, run or read the check it names:

- **Command:** run it. Cite the command and the relevant output.
- **Observable state:** query it live: a repository setting, a
  workflow run, a deployed page, a released version. Cite the query
  and the response.
- **Count:** enumerate every item counted, across repositories when
  the key result spans them. Cite the list and the fraction.

Issues and pull requests in the milestone show where to look, but
never count as evidence. When an issue has closed and its key
result's check still fails, the check decides the score.

When a check can't be run (no access, ambiguous wording), say so and
propose no score for that key result.

## Check in weekly

Before the due date's day, run a check-in instead of a grade. It
writes nothing to the milestone. For each objective, report:

- Each key result's measure now, against its baseline and target.
- A confidence: green on track, yellow at risk, red off track, with
  what blocks it.
- What changed in the last seven days: the milestone's issues closed
  and pull requests merged.
- The issues to work first this week, by the ranking.

Flag a committed objective that can no longer credibly reach 1.0,
with the key results holding it back, that week. Give the user the
options: move other work to deliver it, or accept the miss and its
postmortem.

## Propose scores

Propose scores on the due date's day or after.

- Score each key result from its evidence. Use the partial-credit
  rule the milestone states; otherwise score the share of the
  distance covered from baseline to target, held to 0.0–1.0: from 0
  to 12 repositories, reaching 9 scores 0.75.
- Tick a key result that scores 1.0, and untick any other. Rescore
  ticked key results too, because a passing check can start failing.
- Replace an existing score. Leave each key result's text unchanged.

## Grade the objective

The due date is the milestone's `due_on`. On that day or after:

- A key result whose measure hasn't moved scores as measured,
  usually 0.0.
- The objective's score is the mean of all its key results to one
  decimal, appended to the description with the due date: `Scored
  0.8 on 2026-11-30.` Write it only once every key result has a
  score. Ask the user to settle any key result whose check couldn't
  be run.
- A committed objective below 1.0 adds its postmortem's one-line
  reason: `Scored 0.8 on 2026-11-30: <reason>.`
- The `Scored` line is the month's score, and velocity reads it, so
  keep it once written. A carried milestone's later grade adds a
  line below the earlier ones with the new due date: `Rescored 0.9 on
  2026-12-31.` Each later month adds another.

Later months are planned from these scores, so record each as
measured, without rounding up. Show the user how to read the
objective's score for its type:

- **Committed:** 1.0 is expected and reads green; anything lower is a
  miss and reads red.
- **Aspirational:** expect an average around 0.7, with high variance.
  Judge the score against the month's other aspirational objectives.
  0.7–1.0 is green, 0.4–0.6 yellow, and 0.0–0.3 red.

## Reflect on the result

After scoring the objective, with the user:

1. For a committed objective below 1.0, hold a postmortem: what kept
   it from 1.0, and what would make 1.0 reliable next time. It
   improves planning and assigns no blame. Its answer is the
   `Scored` line's reason. File an issue for each change it names,
   with the `create-issue` skill.
2. Ask the four reflection questions from the grading lesson:
   - Did we accomplish the objective?
   - If not, what obstacles did we face?
   - If we could rewrite a key result we achieved in full, what
     would we change?
   - What have we learned that might change our approach next month?
3. Offer a self-assessment: the user's judgement of the score, such
   as a 0.6 against unexpected obstacles. Record it on its own line
   after the `Scored` line, `Self-assessment: <note>.`, so the
   measured score stays as measured.
4. Keep every aspirational key result below 1.0 on the list until it
   reaches 1.0. Settle with the user whether its milestone stays open
   or a later milestone restates it. Ask the user about a committed
   objective's key results below 1.0.

## Write the scores

Write nothing until the user confirms the drafts.

1. Draft the canonical milestone's new description, then each
   supporting milestone's from its own key results. Copy the
   canonical `Scored`, `Rescored`, and `Self-assessment` lines to
   each supporting milestone.
2. Show each draft with its title and URL, and per key result the
   proposed score, the previous score, and the evidence. Wait for a
   yes.
3. Before each update, fetch the live description and `diff -u` it
   against the one the draft started from. If they differ, show the
   diff and ask: merge the edits in, overwrite, or stop.
4. Update the canonical milestone, then each supporting one. An
   update replaces the whole description:

   ```bash
   gh api -X PATCH "repos/<owner>/<repo>/milestones/<number>" \
     -f description="$(cat description.md)"
   ```
