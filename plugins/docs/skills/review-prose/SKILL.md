---
name: review-prose
description: Review and rewrite every piece of prose a branch or PR introduces or changes — code comments, docstrings, Markdown docs, READMEs, ADRs, skill and CLAUDE.md text, commit messages, and names — for concision, register, and whether it belongs in the tree. Runs fresh reviewer subagents in rounds, commits each round, and stops at a fixed point or on oscillation. Use when asked to review a PR's docs, comments, or prose, or after refactoring a branch.
---

# Review prose

Vale checks mechanics. This skill checks what Vale can't: register,
redundancy with the code, and whether a sentence is history rather
than documentation. The author has the least distance from the text,
so fresh subagents review it and the author applies their findings.

Run it after refactoring, since refactoring writes prose: extracted
functions get docstrings. After any later edit, re-run it over every
changed file in full.

## Scope

Enumerate every surface from the branch; never sample. `<base>` is the
PR's base branch, or the default branch with no PR.

- Files: `git diff --name-only <base>...HEAD`. Review each changed file
  in full, not only its changed lines: a sentence the diff didn't
  touch can stop passing once its neighbours change.
- Code comments and docstrings in changed source files.
- Markdown docs, READMEs, ADRs, skill text, and `CLAUDE.md` text.
- Commit messages: `git log --format='%H%n%B' <base>..HEAD`, leaving
  out this skill's own "Apply prose review round N" commits. History
  stays as written, so a commit-message finding goes in the report as
  text for the squash-merge message.
- Names the diff introduces: functions, variables, files, skills,
  workflow and job names.

The PR title and description belong to the `create-pr` skill; run it
as its own step.

## Checklist

Paste the `write-technical-prose` rules and this checklist into the
reviewer's prompt. A reviewer given only a reference misses them.

Belongs in the tree:

- A comment earns its place only if it would be true and useful to a
  stranger in 18 months. Keep timeless why, non-obvious patterns, and
  protocol details the code doesn't show.
- Prose that restates what a line, command, or config already says
  goes.
- Change narration ("previously", "now uses", "fixed X", "this PR")
  moves to the commit message.
- The why stays at the decision site. A helper's docstring that
  restates its caller's decision goes.
- State the rule, not an inventory. A copied `if:` expression, a list
  of the files a rule applies to, or "X is the only step that does Y
  today" goes stale silently; state the criterion instead.
- Keep every sentence that discloses a speculation or a limit ("wider
  than the call sites that exist today"). Cutting one makes the rest
  read as grounded.

Sentences:

- Concise: cut filler, restated headings, and closing restatements.
- Active voice, with the acting system or person as the subject.
  Literal verbs: a control blocks or allows an actor; it doesn't
  "hold" one.
- Each sentence parses correctly on first reading. Check relative
  clauses for the noun they attach to, and lists for reading as the
  sentence continuing.
- Every "it", "that", and "such" has one possible antecedent.
- A line starting with `#N` renders as a Markdown heading; reword it.
- State the content itself. Cut metanarration: "the sections below",
  "as X explains", "we then looked at".
- Spell out an acronym at first use unless every technical reader
  knows it (API, URL, CLI, PR, CI, DNS, SSH, IP).
- Names say what the thing is or does, in the repo's naming
  convention.

Pages:

- One Diátaxis mode per page; the `write-docs` skill makes that call.
- Apply Fowler's refactorings to prose structure. Link to an argument
  instead of repeating it on another page. Use one term per concept.
  Move content to the page it serves. Merge a heading with a single
  child into its parent. Split a paragraph with two topics.
- Claims agree across pages and with the evidence they cite. A planned
  control is written in the conditional.
- Every `#anchor` link resolves after headings change.

Audience:

- AI-targeted text (skills, `CLAUDE.md`, prompts, hooks) loads every
  relevant turn. Keep it concise, and write it as positive
  instructions that state the chosen approach without naming the
  rejected one. A prohibition with no alternative stays negative.
- Text posted under the user's name in a repo they don't own follows
  the user's external voice guide when they supply one.

## Round

Each round runs three subagents in parallel, each new and given no
earlier round's context, so none anchors on an earlier reading. Give
every subagent the ledger. Every subagent reports findings only and
edits nothing.

1. **Reviewer.** Give it the scoped files and commit messages and the
   checklist. If the repo has `.vale.ini`, it runs Vale
   on the files and reports only the errors, plus the warnings and
   suggestions it agrees with. Quoted text, such as another program's
   output, stays verbatim.
2. **Fresh-context reader.** Give it only the prose: extracted
   comments, docstrings, docs, and commit messages, with no code and no
   conversation. It reports each passage it can't follow. Prose that
   needs the code to make sense either restates the code or is missing
   context.
3. **Audience.** Give it the scoped surfaces, the *Audience* rules,
   and the user's voice guide if they supplied one. It names the
   reader of each surface: future maintainer, PR reviewer, Claude
   loading AI-targeted text, or external contributor. It checks each
   surface against that reader and the *Audience* rules.

Each finding gives the file and line, the rule it breaks, the current
text, and the replacement. Ask each subagent to rank findings by value
and keep its report under 400 words.

Instruct each subagent to:

- Flag a fix that would change a claim's meaning as a **meaning
  question**, with the evidence the claim cites, instead of proposing
  a rewrite.
- Skip a finding whose fix would break another check, so the rounds
  converge.

## Ledger

A fresh reviewer has no memory of earlier rounds. When two wordings
both pass the checklist, it can switch between them each round:
widening a claim's scope, then narrowing it, then widening it again.
The ledger stops that.

- After triage, add one line for each integrated or reversed finding
  that chose between two wordings that both pass, such as "the
  subject of the opening sentence in `README.md#install` is the
  plugin".
- Pass the whole ledger to every later subagent as settled decisions
  not to reverse.
- Put the round's ledger lines in that round's commit message body.
  `git log <base>..HEAD` then recovers the ledger after an
  interruption.

## Triage

Classify every finding before applying any:

- **Integrate.** Apply it. Two subagents reporting the same problem
  independently is strong evidence for integrating it.
- **Reverse.** It restores an earlier form. That form is either one the
  ledger names, or one the removed lines in the branch's history
  match: `git log -p <base>..HEAD -- <file> | grep '^-'`. Compare the
  replacement with every earlier version of the sentence; a near
  match counts. Reject it and pin the current form in the ledger.
- **Dismiss.** Reject it with a one-line reason.

Settle each meaning question from the evidence the claim cites. If the
evidence doesn't settle it, ask the user.

## Procedure

1. Enumerate the surfaces per *Scope*. Ask the user for their external
   voice guide if any surface is posted under their name in a repo
   they don't own.
2. Run a round.
3. Triage its findings. Apply the integrated ones.
4. Run the repo's sensors (formatter, linters, tests), and fix what
   they report.
5. Commit the round as "Apply prose review round N", with its ledger
   lines in the body, so it reverts alone.
6. Repeat from step 2 until a round has nothing to integrate. That
   round is the fixed point. Fresh reviewers keep finding something,
   so a round with no findings at all is not the target.
7. Stop early, and report, when a round integrates a rewrite of a
   sentence that an earlier round changed.

## Report

End with:

- One line per round: its commit, and its integrate, reverse, and
  dismiss counts.
- The findings from each subagent, grouped by subagent, with each
  one's classification.
- The ledger.
- Any meaning question still open, with its evidence.
- Why the loop stopped: the fixed point, or the oscillation that ended
  it.
