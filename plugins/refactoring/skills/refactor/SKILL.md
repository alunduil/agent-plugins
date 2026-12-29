---
name: refactor
description: Improve a change's code and prose with refactorings from Martin Fowler's catalogue, round after round, until a round finds nothing worth integrating. Use when asked to refactor or improve a PR, a branch's diff, or a document, or to apply Fowler's refactorings. Each round a fresh reviewer reports smells, each finding is integrated, rejected as a reversal, or dismissed, and each integrated move lands as its own commit. Pass "report only" to stop after the first round's findings.
---

# Refactor

Run Fowler's catalogue (<https://refactoring.com/catalog/>) over a
change in rounds. One round leaves smells that surface only once its
refactorings land, so the loop repeats until a round integrates
nothing. `/simplify` makes one unnamed cleanup pass; this skill names
every move and stops at a fixed point. The `review-pr` skill, where
installed, judges the same diff and reports; this skill changes it.

## Scope

The input is the checked-out branch's change against its base: a PR
(check its branch out first), the branch's diff, or files the user
names. Find the base and the touched lines:

```bash
git fetch origin <base>
git merge-base origin/<base> HEAD
git diff <merge-base> --
```

- Refactor only lines the change touches. Files the user names are in
  scope in full. A smell outside them, or a
  move that touches another concern, becomes a separate issue.
- The rule of three gates extraction: extract a function, file, or
  section at its third use, or sooner when it names an obvious
  concept.
- Find the repo's sensors before the first round: `.pre-commit-config.yaml`,
  a `justfile` or `Makefile`, the CI workflows, and `CLAUDE.md` or
  `CONTRIBUTING.md`.

## Round

Each round has four steps: find, classify, apply, record.

### Find

Start a fresh read-only subagent each round, so it doesn't anchor on
earlier rounds. Brief it with:

- The diff command and the files in scope.
- The reader of each file: who maintains the code, or who reads the
  document and what they already know. Include any format the repo
  requires for that document.
- The smell map below that fits each file.
- The settled-decisions ledger, as "don't reverse these".
- "Report findings only. Do not edit files."
- For each finding: file and line, the catalogue entry, the current
  text, and the replacement. Rank by value, skip matters of taste, and
  keep the report under 400 words.

Code smells, from Fowler's vocabulary, with their usual moves:

- Mysterious Name: Rename Variable, Rename Function, Rename Field.
- Duplicated Code: Extract Function, Slide Statements, Pull Up Method.
- Long Function: Extract Function, Decompose Conditional, Replace Temp
  with Query, Split Loop.
- Long Parameter List or Data Clumps: Introduce Parameter Object,
  Preserve Whole Object.
- Divergent Change or tangled stages: Split Phase, Move Function.
- Shotgun Surgery or Feature Envy: Move Function, Move Field,
  Combine Functions into Class.
- Primitive Obsession or magic values: Replace Primitive with Object,
  Replace Magic Literal.
- Repeated Switches: Replace Conditional with Polymorphism.
- Loops: Replace Loop with Pipeline.
- Lazy Element, Speculative Generality, or Middle Man: Inline
  Function, Remove Dead Code, Remove Middle Man.
- Message Chains: Hide Delegate.
- Comments that explain a block: Extract Function, Introduce
  Assertion.

Prose smells, mapped to the refactoring that fixes each:

- A fact in the wrong section: Slide Statements within a section,
  Move Function across sections.
- A paragraph doing two jobs: Extract Function.
- A section or bullet that adds nothing: Inline Function, Remove Dead
  Code.
- The same fact said twice: Slide Statements to merge them, or Remove
  Dead Code and link to its one home.
- One thing under several names: Rename Variable.
- Chronology tangled with analysis: Split Phase.
- An unexplained number: Replace Magic Literal.
- A heading with a single child: Inline Function.

### Classify

Put every finding in one class:

- **Integrate**: it improves the change for its reader.
- **Reverse**: it restores an earlier form, one the ledger names or one
  an earlier version of the same lines shows
  (`git log -p <merge-base>..HEAD -- <file>`). Reject it and pin the
  choice in the ledger.
- **Dismiss**: anything else, with a one-line reason.

### Apply

Apply each integrated finding as one step:

1. Make the move. Name it from the catalogue only when it fits the
   entry's definition and preserves behaviour. A behaviour change gets
   no catalogue name.
2. Run the repo's sensors. When the move caused a failure, discard its
   uncommitted edits (`git restore <files>`) and dismiss the finding
   with the failure as its reason.
3. Commit the move alone, so a bad step reverts alone. A named move's
   subject names it ("Extract function for the retry backoff"); an
   unnamed move's subject states the change plainly. Record catalogue
   entries considered and declined for these lines in the commit body.

### Record

Add one ledger line per choice the round made: what changed, or what
was kept, and why. Pass the whole ledger to every later reviewer.

## Stop

- Stop at the first round with nothing to integrate. Fresh reviewers
  keep finding something, so an empty report is not the target.
- If a commit undoes an earlier round's move, revert that commit and
  stop with a report.
- A "report only" request skips finding the sensors and stops after
  the first Find and Classify, reporting the findings by class.

## Report

For each round, list the findings by class: each integrated move with
its commit, each reversal with the ledger line it matches, and each
dismissal with its reason. Then name any smell left on purpose, with
the reason.

In a PR description, mention a move only as a Gotcha in the
`create-pr` skill's format, where installed, and only where the
catalogue name tells the reviewer something the prose doesn't. A move
made against an earlier commit of the same PR stays in that move's
commit body.
