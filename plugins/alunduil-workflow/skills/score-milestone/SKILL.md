---
name: score-milestone
description: Score a monthly OKR GitHub milestone's key results 0.0–1.0 against each one's own check, and record the scores once the user confirms. Use when asked to score or grade a milestone or a month's OKRs, review OKR progress, run the weekly check-in, pick the issues to work on next, or record a month-end result.
---

# Score milestone

A milestone titled `YYYY-MMT: <objective>` holds one objective. `T` is
its type: `C` for committed, `U` for aspirational. A title with no
letter is committed. The milestone's description lists the key results
that measure the objective, each ending with its latest score and ticked
when that score is 1.0:

```markdown
As measured by:

- [ ] <measure> rises from <baseline> to <target>. — 0.4
- [x] <measure> falls from <baseline> to <target>. — 1.0
```

A key result ending `— deliverable` or `— observation` keeps that suffix; append
the score after it: `— deliverable, 1.0`. A key result the user
drops at grading is marked `dropped`, as in `— 0.4, dropped`, per
*Reflect on the result*. It keeps its score, and check-ins and later
grades skip it.

Issues are the work that moves a key result. Score every key result,
except those marked `dropped`, from its own check, whatever state its
issues are in.

Read [plan-milestone's SOURCES.md](../plan-milestone/SOURCES.md)
before changing a rule; it gives each rule's source, or the reason it
departs from Google's OKR guidance.

## Find the milestones

Find milestones with the functions in
[plan-milestone's *Operations*](../plan-milestone/SKILL.md#operations):

- **A URL or title the user gives:** search `inbox_milestones all`;
  a title matches the canonical milestone and its supporting ones.
- **A weekly check-in or month-end grade with no milestone named:**
  take every milestone in `inbox_milestones open` titled with the
  month being checked in on or graded: the canonical milestones and
  their supporting ones.

A description starting `Supports: <URL>` marks a supporting milestone,
and the URL names its canonical milestone. The canonical milestone's
key results grade the objective. Its supporting milestones share its
title and hold key results for their own repository's contribution;
score those too, but leave them out of the objective's score.

## Gather evidence

For each key result, run or read the check that its sentence and the
milestone's `Grading:` line name:

- **Command:** run it. Cite the command and the relevant output.
- **Observable state:** query it live, such as a repository setting,
  a workflow run, a deployed page, or a released version. Cite the query
  and the response.
- **Count:** enumerate every item counted, across repositories when
  the key result spans them. Cite the list and the fraction.

Issues and pull requests in the milestone show where to look.

When a check can't be run (no access, ambiguous wording), say so,
leave that key result unscored, and ask the user to settle it.

## Check in weekly

Each week before the milestone's due date (`due_on`), run a
check-in. It writes nothing to the milestone. For each objective,
report:

- Each key result's measure now, against its baseline and target.
- Each key result's confidence: green on track, yellow at risk, red
  off track. For yellow or red, name what blocks it.
- What changed in the last seven days: the milestone's issues closed
  and pull requests merged.
- Each open issue the [Inbox project](https://github.com/users/alunduil/projects/3)
  board hides:
  - one whose board status is Closed while the issue is open;
  - one blocked by an issue in neither its objective's milestones nor
    an earlier-ranked milestone, unless the canonical milestone's
    `Exceptions:` records that blocker. The Blocked column misses
    these because it ignores milestones.

  For a Closed status, propose setting the board status to match the
  open issue. For a blocked issue, propose the fix that
  [plan-milestone's *Blockers*](../plan-milestone/SKILL.md#blockers)
  gives for that blocker's case.

Then name the issues to work first this week: the open, unblocked
issues of the highest-ranked objective that has any. An earlier title
month ranks higher, and within a month committed objectives rank above
aspirational ones, then by title, per [plan-milestone](../plan-milestone/SKILL.md).

When a check-in finds that a committed objective will not reach 1.0
at the current pace, flag it and name the key results short of target.
Give the user the options: move other work to deliver it, or accept
the miss and its postmortem.

## Propose scores

Run *Propose scores* and *Grade the objective* on or after the due
date.

- Score each key result from its evidence. Use the partial-credit
  rule the milestone states; otherwise score the share of the
  distance covered from baseline to target, held to 0.0–1.0. For
  example, a key result from 0 to 12 repositories that reaches 9
  scores 0.75.
- Tick a key result that scores 1.0, and untick any other. Rescore
  ticked key results too, because a passing check can start failing.
- End each key result with its new score, replacing any earlier one;
  a key result marked `dropped` keeps its score and mark.
  Leave each key result's text unchanged.

## Grade the objective

- A key result whose measure hasn't moved from its baseline scores
  0.0.
- The objective's score is the mean of its key results' scores, to one
  decimal, appended to the description as a line dated with the
  milestone's due date: `Scored 0.8 on 2026-11-30.` Draft it only once
  every key result has a score.
- For a committed objective below 1.0, end the latest `Scored` or
  `Rescored` line with the postmortem's answer to the obstacles
  question, once *Reflect on the result* has it:
  `Scored 0.8 on 2026-11-30: <reason>.`
- Each `Scored` or `Rescored` line is the score for the month of its
  date, so leave every `Scored` and `Rescored` line unchanged once
  written. plan-milestone's velocity check reads the latest one. A
  carried milestone's later grade adds a line below the earlier ones
  with the new due date: `Rescored 0.9 on 2026-12-31.` Each later month
  adds another.

Later months are planned from these scores, so record each as
measured. Show the user how to read the objective's score for its
type:

- **Committed:** 1.0 is expected and reads green; anything lower is a
  miss and reads red.
- **Aspirational:** expect an average around 0.7, with high variance.
  0.7–1.0 is green, 0.4–0.6 yellow, and 0.0–0.3 red.

## Reflect on the result

Run these with the user after proposing the objective's score and
before *Write the scores*:

- **Committed below 1.0:** hold a postmortem. Write it to improve
  planning, and assign no blame. From evidence, draft an answer to
  each of the four questions in
  [Ending the OKR Cycle](https://www.whatmatters.com/okrs-explained/grading-okrs),
  then confirm the answers with the user:
  - Did we accomplish the objective?
  - If not, what obstacles did we face? Trace each to its cause:
    the issue, board status, blocker, or decision that held the
    work.
  - If we could rewrite a key result we achieved in full, what
    would we change?
  - What have we learned that might change our approach next month?

  File an issue for each change the answers name, with the
  `create-issue` skill.
- **Aspirational:** offer a self-assessment: the user's judgement of
  the score, such as "a 0.6 is a strong result given unexpected
  obstacles". Record it on its own line after the latest `Scored` or
  `Rescored` line, `Self-assessment: <note>.`, so the measured score
  stays as measured.
- **Committed at 1.0:** no reflection.

For an aspirational objective, keep each of the canonical milestone's
key results until that key result reaches 1.0, so the objective's
milestones stay open and the objective carries into the next month. For
a committed objective, ask the user whether to keep or drop each of the
canonical milestone's key results below 1.0. A kept one also holds the
objective's milestones open and carries the objective into the next
month. Mark a dropped one by appending `, dropped` to its score, as in
`— 0.4, dropped`; it no longer holds the objective's milestones open.

## Write the scores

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
