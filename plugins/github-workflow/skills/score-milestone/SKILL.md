---
name: score-milestone
description: Score a `YYYY-MM` GitHub milestone's key results 0.0–1.0, each against its own check, and record the scores after confirmation. Runs at any time — weekly to track progress, and after the due date to record whether the objective landed and its grade. Use when asked to score, grade, or review a milestone, check progress on its key results, or record a month-end result.
---

# Score milestone

A milestone titled `YYYY-MM: <objective>` holds one objective. Its
description lists the key results that measure it:

```markdown
Type: committed | aspirational

As measured by:

- [ ] <key result> — <kind>
- [x] <key result> — <kind>, 1.0
```

Each key result is an output or an observable state, graded 0.0–1.0
like a progress bar. Issues are the tactical work that helps a key
result move. Grade every key result from its own check, whatever
state its issues are in.

## Find the milestones

Take a milestone URL, or a title searched across the repositories
owned by `alunduil`, `dungeon-studio`, and `qua-world`.

- List an owner's repositories: `gh api --paginate
  "users/<owner>/repos?per_page=100&type=owner"`, keeping those not
  archived and with issues enabled.
- List a repository's milestones: `gh api --paginate
  "repos/<owner>/<repo>/milestones?state=all&per_page=100"`.

A description starting `Supports: <URL>` marks a supporting milestone;
the URL is its canonical milestone. Score the canonical milestone.
Its supporting milestones are those with the same title whose
`Supports:` line names it.

## Gather evidence

For each key result, run or read the check it names:

- **Command:** run it. Cite the command and the relevant output.
- **Observable state:** query it live: a repository setting, a
  workflow run, a deployed page, a released version. Cite the query
  and the response.
- **Count:** enumerate every item counted, across repositories when
  the key result spans them. Cite the list and the fraction.

Issues and pull requests in the milestone point to where to look.
They are never evidence of a score: a closed issue whose key result's
check still fails leaves that key result where the check puts it.

When a check can't be run (no access, ambiguous wording, an event
still pending), say so and propose no score for that key result.
After the due date, an event that didn't happen in its window scores
as measured, usually 0.0.

## Propose scores

- Score each key result from its evidence. Use the partial-credit
  rule the key result states; otherwise score the fraction of its
  target reached: 9 of 12 repositories scores 0.75.
- A key result scoring 1.0 is ticked: `- [x] <key result> — <kind>,
  1.0`. Any other score is unticked: `- [ ] <key result> — <kind>,
  0.5`.
- Rescore a ticked key result whose check now fails, and untick it.
- Replace an existing score; leave each key result's text and kind
  unchanged.

Show the user, per key result: the proposed score, the previous
score, and the evidence.

## After the due date

The due date is the milestone's `due_on`. Once it has passed, also
grade the objective:

- Its score is the mean of all its key results to one decimal,
  appended as the description's last line: `Scored 0.8.` Write it
  only once every key result has a score; ask the user to settle any
  key result whose check couldn't be run.
- A committed objective below 1.0 adds a one-line reason: `Scored
  0.8: <reason>.` Treat a milestone with no `Type:` line as committed.
- Replace an existing `Scored` line.

The objective landed when it scores 1.0. The score is velocity data
for ranking later months: record it as measured. When an objective
below 1.0 still matters, tell the user which key results fell short,
so a later milestone can restate them.

## Write the scores

Write nothing until the user confirms the drafts.

1. Draft the canonical milestone's new description, then each
   supporting milestone's. A supporting milestone copies key results
   word for word, so match them on the text before ` — <kind>`. Copy
   each matched key result's tick and score, and the `Scored` line.
2. Show each draft with its title and URL. Wait for a yes.
3. Before each update, fetch the live description and `diff -u` it
   against the one the draft started from. If they differ, show the
   diff and ask: merge the edits in, overwrite, or stop.
4. Update the canonical milestone, then each supporting one. An
   update replaces the whole description:

   ```bash
   gh api -X PATCH "repos/<owner>/<repo>/milestones/<number>" \
     -f description="$(cat description.md)"
   ```
