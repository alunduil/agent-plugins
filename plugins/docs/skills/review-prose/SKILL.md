---
name: review-prose
description: Review and rewrite every piece of prose a branch introduces or changes — code comments, docstrings, user-facing strings, metadata fields, Markdown docs, READMEs, architecture decision records (ADRs), skill and CLAUDE.md text, and names — for concision, register, and whether it belongs in the tree. Reports findings on the text the repo's merge keeps (PR title and body, or commit messages). Runs fresh subagents in rounds and commits each round's fixes. Use when asked to review a PR's docs, comments, user-facing strings, or prose, or after refactoring a branch.
---

# Review prose

Vale checks mechanics. This skill checks what Vale can't: register,
redundancy with the code, and whether a sentence is history rather
than documentation. An author rereading their own text sees what they
meant to write, so fresh subagents review the text. The agent running
this skill, the author, triages the subagents' findings and applies
the ones it integrates, except findings on the merge text, which it
reports.

Run this skill after refactoring, since refactoring adds prose:
extracted functions get docstrings. Run it again after any later edit.

## Enumerate the surfaces

Enumerate every surface from the branch. `<base>` is the PR's base
branch, or the default branch when the branch has no PR.

- Files: `git diff --name-only <base>...HEAD`. Review each changed file
  in full: a sentence the diff didn't touch can stop passing once its
  neighbours change.
- Code comments and docstrings in changed source files.
- User-facing strings in changed source files: error, log, and help
  messages, prompts, and interface text.
- Every human-readable field in changed metadata files, such as
  `description:` in a plugin manifest, package manifest, or skill
  front matter, or the description of an input to an action or
  workflow.
- Changed Markdown docs, READMEs, ADRs, skill text, and `CLAUDE.md`
  text.
- The merge text: the text the repo's merge keeps in `git log`. Read
  the merge settings:

  ```bash
  gh api repos/:owner/:repo --jq '{allow_squash_merge, allow_merge_commit, allow_rebase_merge, squash_merge_commit_title, squash_merge_commit_message, merge_commit_message}'
  ```

  Review the text each allowed merge method keeps:

  - Squash merge allowed with `squash_merge_commit_message` set to
    `PR_BODY`, or merge commits allowed with `merge_commit_message`
    set to `PR_BODY`: the open PR's title and body.
  - Merge commits or rebase allowed, or squash merge with
    `squash_merge_commit_message` set to `COMMIT_MESSAGES`: the commit
    messages, `git log --format='%H%n%B' <base>..HEAD`, leaving out
    this skill's own "Apply prose review round N" commits.
- Names the diff introduces: functions, variables, files, skills,
  workflow and job names.

## Checklist

Belongs in the tree:

- Keep a comment only if it would be true and useful to a stranger in
  18 months. Keep timeless why, non-obvious patterns, and protocol
  details the code doesn't show.
- Cut prose that restates what a line, command, or config already
  says.
- Move change narration ("previously", "now uses", "fixed X", "this
  PR") to the merge text.
- A comment that explains a decision states in one sentence why a
  stranger should leave the code as it is. Merge a reason that spans
  several sentences into one. Move the evidence behind the reason to
  the merge text: measurements, sample windows, margins, a
  setting's cost, and how the setting's value was found. A changed
  value whose reason is obvious or lives in the merge text needs
  no comment.
- Put a comment that explains a decision in the code that makes the
  decision. Cut a helper's docstring that restates its caller's
  decision.
- Replace an inventory, such as a copied `if:` expression, a list of
  the files a rule applies to, or "X is the only step that does Y
  today", with the criterion behind it. An inventory goes stale
  silently.
- Keep every sentence that discloses a speculation or a limit of a
  claim that stays in the text ("wider than the call sites that exist
  today"). Cutting one makes the rest read as grounded. Move a limit of
  a comment's evidence to the merge text with that evidence.

Sentences:

- Active voice, with the acting system or person as the subject.
  Literal verbs: a control blocks or allows an actor; it doesn't
  "hold" one.
- Reword any garden-path sentence: one that misparses on first
  reading. Check that:
  - each relative clause attaches to the intended noun.
  - a dropped "that" doesn't make a clause's subject read as the
    verb's object ("the check found the file contained errors").
  - no list reads as a continuation of the sentence before it.
- Every "it", "that", and "such" has one possible antecedent.
- In a commit message written in an editor, or a prose line not meant
  as a heading, reword a line that starts with `#`. Git deletes it
  from a commit message written in an editor, and `#` followed by a
  space renders as a Markdown heading.
- State the content itself. Cut metanarration: "the sections below",
  "as X explains", "we then looked at".
- Spell out an acronym at first use unless every technical reader
  knows it (API, URL, CLI, PR, CI, DNS, SSH, IP).
- Names say what the thing is or does, in the repo's naming
  convention.

Pages:

- One Diátaxis mode per page; the `write-docs` skill picks the mode.
- Apply [Fowler's refactorings](https://refactoring.com/catalog/) to
  prose structure. Link to an argument instead of repeating it on
  another page. Use one term per concept. Move content to the page it
  serves.
- Claims agree across pages and with the evidence they cite. Write a
  planned feature or safeguard in the conditional ("would block").
- Every `#anchor` link resolves after headings change.

## Run a round

Each round, the author runs three fresh subagents in parallel and gives
them nothing from earlier rounds except the ledger, so none anchors on
an earlier reading. Every subagent reports findings only and edits
nothing.

1. **Reviewer.** Give it the surfaces. Load the `write-technical-prose`
   skill, and paste its rules and the checklist into the reviewer's
   prompt. If the repo has `.vale.ini`, the
   reviewer runs Vale on the files and reports only the errors, plus
   the warnings and suggestions it agrees with. The reviewer leaves
   quoted text, such as another program's output, as written.
2. **Fresh-context reader.** Give it the text of every surface,
   without the surrounding code or the conversation, and pair
   each user-facing string with the condition under which the program
   emits it. It reports each passage it can't follow, citing the
   rule that a reader without the code or the conversation can follow
   every passage. Prose that needs the code to make sense either
   restates the code or is missing context. For a code comment that
   explains a decision, it proposes stating a missing reason in the
   comment, in one sentence. For every code comment, it proposes adding
   other missing context to the merge text and moving the comment's
   evidence there.
3. **Audience.** Give it the surfaces and the user's voice guide if
   they supplied one. It names the reader of each surface: future
   maintainer, PR reviewer, person who runs the program, Claude
   loading AI-targeted text, or external contributor. It checks each
   surface against that reader, and checks that:
   - AI-targeted text (skills, `CLAUDE.md`, prompts, hooks), which
     loads every relevant turn, is concise and is written as positive
     instructions that state the chosen approach without naming the
     rejected one. A prohibition with no alternative stays negative,
     and a review checklist may name the defect it detects.
   - A skill's `description:` names the requests that should trigger
     the skill. Claude reads it every session to decide whether to load
     the skill.
   - Text the user submits to a repo they don't own follows the user's
     voice guide.

Instruct every subagent to:

- Give each finding the file and line, the commit hash, or the PR
  title or body, the rule it breaks, the current text, and the
  replacement.
- Report only text that breaks a rule or contradicts another passage.
  An empty report is a valid result.
- Rank findings by value, and keep the report under 400 words.
- Leave alone every choice in the ledger, which the author passes to
  it whole.
- Flag a fix that would change a claim's meaning as a **meaning
  question**, with the evidence the claim cites, instead of proposing
  a rewrite.
- Skip a finding whose fix would break another rule, so the rounds
  converge.

## Keep a ledger

The ledger lists each wording an earlier round pinned: the current
form, kept when that round rejected a reversal or dismissed a passing
alternative as a preference. A
fresh subagent has no memory of earlier rounds, so when two wordings
both pass, it can switch between them each round: widening a claim's
scope, then narrowing it, then widening it again. The ledger stops
that.

- After triage, add one ledger line, such as "the subject of the
  opening sentence in `docs/install.md` is the operator", for each
  finding classed Reverse and each finding dismissed as a preference.
- Put the round's ledger lines in that round's commit message body,
  or in the report when the round has no commit.
  `git log <base>..HEAD` then recovers the ledger after an
  interruption.

## Triage findings

Classify every finding before applying any:

- **Integrate.** The current text breaks a rule a subagent checks, or
  contradicts another passage. Apply the finding, or record it for the
  report when it is on the merge text. Two subagents
  reporting the same problem independently is strong evidence for
  integrating it. Integrate the finding even if it restores an earlier
  form. When an earlier round replaced that form, step 7 then stops
  the loop.
- **Reverse.** The current text passes every rule, and the finding
  changes a wording the ledger pins or restores a line the branch
  removed (`git log -p <base>..HEAD -- <file> | grep '^-'`). Compare
  the replacement with every earlier version of the sentence. A
  replacement that restores an earlier version's claim or scope is a
  reversal, even in different words. Reject the finding and pin the
  current form in the ledger.
- **Dismiss.** Reject it with a one-line reason. When the current text
  already passes and the replacement is another passing wording,
  dismiss it as a preference and pin the current form in the ledger.

Settle each meaning question from the evidence the claim cites. If the
evidence doesn't settle it, ask the user, and leave the claim as
written until they answer. Class a settled meaning question as
Integrate when the claim changes and as Dismiss when it stands.

## Procedure

1. Enumerate the surfaces. If the branch is for a repo the user doesn't
   own, ask them for their voice guide.
2. Run a round.
3. Triage its findings. Apply the integrated ones, except findings on
   the merge text: record each of those once for the report.
4. Run the repo's sensors (formatter, linters, tests), and fix what
   they report.
5. If the round changed files, commit it as
   "Apply prose review round N", so one `git revert` undoes it.
6. Repeat from step 2 until a round integrates no finding that
   changes files; that round is the fixed point. Fresh subagents
   usually report something, so dismissed and reversed findings don't
   count, and neither do fixes from step 4.
7. Stop early, after committing, when a fix applied this round
   restores a wording an earlier round replaced. That is oscillation;
   report it.

## Report the result

End with:

- One line per round: its commit, or "no commit" for a round that
  changed no files, and its integrate, reverse, and dismiss counts.
- The findings from each subagent, grouped by subagent, with each
  finding's classification and, for a dismissed finding, its reason.
- The ledger.
- Integrated findings on the PR title and body, for the author to
  apply when regenerating them through the `create-pr` skill in the
  `github` plugin.
- Integrated findings on commit messages. Leave the commits unamended:
  the user decides whether to rewrite them, since a pushed commit takes
  a force-push to rewrite.
- Any meaning question still open, with its evidence.
- Why the loop stopped: the fixed point, or the oscillation that ended
  it.
