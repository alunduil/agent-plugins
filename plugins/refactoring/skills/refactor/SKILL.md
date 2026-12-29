---
name: refactor
description: Improve a branch's changed code and prose, or named files, with refactorings from Martin Fowler's catalogue, round after round, until a round finds nothing to integrate. Use when asked to refactor or improve a PR, a branch's diff, a file, or a document, or to apply Fowler's refactorings, or to find and fix code smells. Each round, a fresh reviewer reports smells. Each finding is integrated, rejected as reversing a settled decision, or dismissed. Each integrated finding is committed alone. Pass "report only" to stop after classifying the first round's findings.
---

# Refactor

Run Fowler's catalogue (<https://refactoring.com/catalog/>) over a
branch's change, or files the user names, in rounds. A round's moves,
each one integrated finding, can expose smells its reviewer could not
report, so the loop repeats. Claude Code's built-in `/simplify` makes
one cleanup pass as one set of edits; this skill commits each move alone
and stops at a fixed point. The `review-pr` skill, where installed,
judges the same change and reports; this skill changes it. Run the
`review-prose` skill, where installed, after this skill to check the
change's prose.

## Scope

The input is the checked-out branch's change against its base, or files
the user names. For a PR, check its branch out first. `<base>` is the
PR's base branch, or the default branch when the branch has no PR. Get
the merge-base, `<merge-base>` below, and the touched lines:

```bash
git fetch origin <base>
git merge-base origin/<base> HEAD
git diff <merge-base> --
```

For files the user names, `<merge-base>` is `HEAD` before the first
round. Outside a report-only run, put the line `merge-base: <hash>` in
the first round's ledger lines (see Record); a resumed named-files run
reads `git log` back from `HEAD` to that line and uses that hash as
`<merge-base>`.

- Refactor only lines the change touches. Files the user names are in
  scope in full. File a smell outside the scope as a separate issue.
  File a finding the same way when its fix touches a concern the
  change, or the named files, don't address.
- Locate the repo's sensors before the first round: the checks it runs
  on a change, such as tests, linters, formatters, and type checkers.
  Look in `.pre-commit-config.yaml`, a `justfile` or `Makefile`, the CI
  workflows, and `CLAUDE.md` or `CONTRIBUTING.md`. Run them once to
  learn which checks already fail.
- A run is report-only when the user passes "report only". It changes
  both bullets above; see Stop.

## Round

Each round has four steps: Find, Classify, Apply, Record.

### Find

Start a fresh read-only reviewer subagent each round, so it doesn't
anchor on earlier rounds. Brief it with:

- For a branch, the diff command with `<merge-base>` filled in, and
  the touched files. For named files, the files, read in full.
- The reader of each file: who maintains the code, or who reads the
  document and what they already know. Include any format the repo
  requires for that document.
- The code or prose smell list that fits each file.
- The settled-decisions ledger (see Record), as "keep these as they
  are".
- "Report findings only. Do not edit files."
- For each finding: file and line, the catalogue entry if one fits,
  the current text, and the replacement. Rank by value, skip matters of
  taste, and keep the findings under 400 words.

Code smells, from Fowler's vocabulary, with the refactorings that fix
each:

- Mysterious Name: Rename Variable, Rename Function, Rename Field.
- Duplicated Code: Extract Function, Slide Statements, Pull Up Method.
- Long Function: Extract Function, Decompose Conditional, Replace Temp
  with Query, Split Loop.
- Long Parameter List or Data Clumps: Introduce Parameter Object,
  Preserve Whole Object.
- Divergent Change, such as tangled stages: Split Phase, Move Function.
- Shotgun Surgery or Feature Envy: Move Function, Move Field,
  Combine Functions into Class.
- Primitive Obsession, such as magic values: Replace Primitive with
  Object, Replace Magic Literal.
- Repeated Switches: Replace Conditional with Polymorphism.
- Loops: Replace Loop with Pipeline.
- Lazy Element, Speculative Generality, or Middle Man: Inline
  Function, Remove Dead Code, Remove Middle Man.
- Message Chains: Hide Delegate.
- Comments, such as one that explains a block: Extract Function,
  Introduce Assertion.

Prose smells, with the code refactorings that fix each, applied to
sentences, paragraphs, and sections:

- A fact in the wrong place: Slide Statements within a section,
  Move Function across sections.
- A paragraph doing two jobs: Extract Function.
- A section or bullet that adds nothing: Inline Function, Remove Dead
  Code.
- The same fact said twice: Slide Statements to bring the statements
  together and keep one, or Remove Dead Code and link to the one that
  remains.
- One thing under several names, an unclear referent, or a metaphor
  where a plain term exists: Rename Variable.
- Chronology tangled with analysis: Split Phase.
- An unexplained number: Replace Magic Literal.
- A heading with a single child: Inline Function.

### Classify

Put every finding in one class:

- **Integrate**: it improves the code or prose for its reader, and no
  rule under Dismiss names it.
- **Reverse**: it undoes a choice the ledger records, or restores a form
  an earlier commit of the same lines shows (`git log -p
  <merge-base>..HEAD -- <file>`). Reject it, even when it would
  otherwise integrate.
- **Dismiss**: anything else, with a one-line reason. Dismiss a finding
  that Scope says to file as an issue, citing the issue, or in a
  report-only run giving the issue it would file as its reason. Dismiss
  an extraction of a function, file, or section unless the extracted
  content would have at least three uses or names an obvious concept.

### Apply

Apply each integrated finding as one move:

1. Make the move.
2. Run the repo's sensors. When a check that passed before the move
   fails, discard the move: restore its edits (`git restore <files>`)
   and delete the files the move created (`git clean -f <new files>`).
   Dismiss the finding with that failure as its reason.
3. Commit the move alone, so `git revert` can undo a bad move by itself.
   Name a move after a catalogue entry only when it fits the entry's
   definition and preserves behaviour, or for prose, meaning; the commit
   subject then names the entry ("Extract function for the retry
   backoff"). Any other move's subject states the change plainly. In the
   commit body, list any other catalogue entries you considered for the
   move's lines and why you didn't apply them.

### Record

Add one ledger line per classified finding: what changed, or what was
kept, and why. Add the round's ledger lines, under a `Ledger:` heading,
to the body of its last commit (`git commit --amend`), so `git log
<merge-base>..HEAD` recovers the ledger after an interruption. A round
with no commit is the last; its ledger lines go in the Report.

## Stop

- Stop at the first round with nothing to integrate. A round whose
  findings are all dismissed or rejected as reversals has nothing to
  integrate.
- If a move's commit undoes an earlier round's move, a reversal
  Classify missed, revert the new commit, stop, and write the Report
  with this round's ledger lines.
- A report-only run skips locating the sensors and stops after the first
  Find and Classify, reporting the findings by class. It gives each
  issue it would file as that finding's dismissal reason.

## Report

For each round, list the findings by class: each integrated finding with
its move's commit, or in a report-only run with its replacement, each
reversal with the ledger line or earlier commit it matches, and each
dismissal with its reason. Then list the issues Scope filed and, outside
a report-only run, the last round's ledger lines.

When writing or regenerating the PR's description, mention a move only
as a Gotcha, a note on what will surprise the PR's reviewers, in the
`create-pr` skill's format where installed. Mention it only where the
catalogue entry the move is named after tells the PR's reviewers
something the rest of the description doesn't, and only where the text
it changed was as it stood where the PR's branch left `<base>` (`git
merge-base origin/<base> HEAD`): the PR's reviewers see that form in the
diff, never a form one of the PR's commits wrote. In a branch run every
move is on lines one of the PR's commits wrote, so the description
mentions none of them; each is named only in its own commit.
