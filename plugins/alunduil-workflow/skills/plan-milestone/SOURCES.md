# Sources for the milestone skills

Each rule in `plan-milestone` and `score-milestone`, with the passage
it follows or the reason it departs. Read this before changing a rule.

Sources:

- **Playbook:** [Google's OKR playbook](https://www.whatmatters.com/resources/google-okr-playbook).
- **Grading:** [Ending the OKR Cycle](https://www.whatmatters.com/okrs-explained/grading-okrs).
- **Weekly:** [Why We Don't Grade OKRs Weekly](https://www.whatmatters.com/faqs/weekly-okr-grading-check-in).
- **Tracking:** [Tracking OKR progress](https://www.whatmatters.com/okrs-explained/goal-tracking-okr-progress).
- **Cadence:** [OKR timeframe](https://www.whatmatters.com/okrs-explained/okr-timeframe).
- **Changes:** [Changing OKRs mid-cycle](https://www.whatmatters.com/okrs-explained/changing-okrs-process).

John Doerr's *Measure What Matters* hasn't been checked against these
rules.

A **departure** is a rule the sources don't make. Most adapt OKRs from
a team to one person working across many repositories with agents.

## Cycle and ranking

| Rule | Basis |
| --- | --- |
| Objectives run on a monthly cycle | Cadence: "Some pick a six-week cadence, or even a monthly one"; "Choose the cycle length that best aligns with your organization's natural rhythm". Objectives from 2026-10 to 2026-12 mostly took two to five weeks. |
| Key results are written only when an objective's month is planned | Cadence: "set your OKRs only for the next cycle". |
| The title's prefix ranks objectives; within a month, committed ones rank above aspirational ones, then by title | Departure: one person works serially and needs an order for later objectives, and a committed objective is expected to reach 1.0. A candidate's key results are written or rechecked only when its month is planned, so candidates keep to Cadence's "set your OKRs only for the next cycle". |
| Work goes to the highest-ranked objective with an open, unblocked issue | Departure: the sources say nothing about order within a cycle. |
| Weekly check-in that writes nothing; grades on or after the due date | Weekly: a check-in prompts "action to get it back on track" when an objective slips, and grading's purpose is "to provide the impetus to craft new OKRs for the next OKR cycle". Tracking: "Tracking should be an integral part of every week". Grading's title, "Ending the OKR Cycle", places grading at the cycle's end. |
| Check-in reports each measure and a red/yellow/green confidence | Tracking: altitude ("Where are we?") and attitude ("How do we feel about achieving our Key Result?"). |
| Check-in flags issues the Inbox project hides | Weekly: check-ins ask "Are there any blockers that could stop you from achieving your objectives?" The objective "2026-11: Every coding agent reads the same repo guide" missed 1.0 because open issues had the Closed status on the Inbox project board, or were blocked by later-ranked work. |
| A candidate whose key results reach their targets during the month being closed is moved to that month and graded | Departure: keeps each month's history true to when the work happened. |
| Objectives taken into a month's plan, carried or candidate, are moved to the month being planned | Departure: the title month is the month the work is planned for, so check-ins and grades follow its due date. |
| A new objective takes the month of the later of the two objectives it ranks between, or, ranked below every other, the month after the latest month any open objective holds | Departure: the title's month sets its rank, and the later month leaves the planned month's capacity as sized; the month after keeps the new objective last. |
| A committed objective that will not reach 1.0 at the current pace is flagged in each check-in that finds it | Playbook: "The expected score for a committed OKR is 1.0". Tracking: a monthly check-in "can't serve as an effective early warning signal". |
| An objective's milestones stay open and the objective carries into the next month while they have open issues not set aside at month end, or the canonical milestone has a kept key result below 1.0. An aspirational objective keeps each canonical key result until that key result reaches 1.0; a committed objective keeps each canonical key result below 1.0 that the user chose to keep at grading | Playbook: aspirational OKRs "should remain on a team's OKR list until they are completed", "carrying them forward from quarter to quarter as necessary". [Setting Up for Next Cycle](https://www.whatmatters.com/okrs-explained/what-to-do-with-old-okrs): the team retires, rewrites, revisits, recrafts, or drops an unfinished OKR when it sets up the next cycle, which here is grading and planning. Departure: the page lets the team retire or drop an aspirational OKR; the skill keeps every aspirational key result until 1.0, per the playbook. Departure for committed objectives: in 2026-11, closing a committed objective's milestone while it had open issues hid that unfinished work. |
| A dropped key result ends `, dropped` and keeps its score; check-ins and later grades skip it, and a carried objective's next plan removes it. Issues that move only dropped key results, or unblock only issues that do, leave the milestone once the user agrees | Departure: the sources give no rule for recording a drop. Grading: "For every Key Result, we mark how far we got." Playbook: dropping an OKR "disguises persistent problems of prioritization, resource availability", so the line stays visible. *Assigning issues* keeps an issue in a milestone only while it moves a key result or unblocks an issue that does. |
| Scope is the Inbox repositories; velocity counts across them | Departure: one person's capacity spans every repository. |

## Objectives

| Rule | Basis |
| --- | --- |
| Title is `YYYY-MMT: <objective>`, with `T` the type letter | Playbook: "If your Objective doesn't fit on one line, it probably isn't crisp enough." Departure in the letter: the Inbox project sorts by milestone title, so `C` before `U` puts committed objectives first within a month; `U` stands for uncommitted, since `A` would sort before `C`. |
| A rational observer can tell whether it was achieved | Playbook: "should be obvious to a rational observer whether an Objective has been achieved". |
| Aggressive yet realistic | Playbook. |
| Names a benefit to someone outside the work | Playbook, trap 5. |
| Starts from what its users need; business as usual is reworded | Playbook, traps 2 and 3. |
| Significant maintenance gets a service-level objective | Playbook, litmus tests: important activities "that aren't covered by OKRs … add more"; committed example "ensuring that a service meets its SLA". |
| `Non-goals:` and `Exceptions:` lines | Departure: local bookkeeping. |

## Key results

| Rule | Basis |
| --- | --- |
| Key results state outcomes; an activity is restated as the count or rate it changes | Playbook: "must describe outcomes, not activities"; the consult, help, analyze, participate test. |
| A release, merge, or launch is only evidence | Playbook, trap 5's "Launch X"; a release or merge is the same kind of output. |
| Graded without asking the author | Playbook: "objectively assign a grade". Grading: "verify the score, with no debate". |
| Measure, baseline, and target, with a `Baselines:` line | Departure: the sources never require a baseline. The playbook's "Improve daily sign-ups by 25 percent by May 1" implies one. Under a format without baselines, an early draft of the 2027-02 candidate "The work that matters most to me gets done first" passed review with the key result "the architecture decision record (ADR) is written". |
| One plain sentence per key result; commands, populations, windows, and exclusions on a `Grading:` line | Playbook: "Make sure the metrics are unambiguous". Departure in the plain sentence and separate line: the 2027-01 plan's review rounds moved commands and regexes into key results, and blocking failures rose from 6 to 9. |
| Baselines read from the configuration that manages the measured system, then confirmed live | Departure: the sources say nothing on evidence. A 2027-01 draft's baseline left out TrueNAS's Tailscale serve file: the running app didn't show it, and Terraform manages it. |
| Partial credit is the share of the distance from baseline to target, held to 0.0–1.0 | Grading: "For every Key Result, we mark how far we got." |
| Together sufficient | Playbook, trap 6. Departure in narrowing the objective: the 2027-01 title "Nothing I encrypt today can be decrypted by a future quantum computer" claimed channels its non-goals excluded. |
| Two to four per objective | Departure: the sources give no number. |
| Dated only when the target has a date of its own | Playbook: "Use real dates." Departure in leaving other key results undated: a measure with a baseline shows its progress each day. |
| Supporting milestones state their repository's contribution | Playbook: "OKRs committing to each group's contribution should appear explicitly in each such group's OKRs." |
| A fresh subagent reviews each draft, up to three rounds, stopping when blocking failures rise | Departure: the sources don't review drafts. On 2026-12-28 a reviewer given the playbook found five failed tests that the drafting session had missed. The 2027-01 plan's rounds went from 6 to 9 blocking failures. |
| The writing tests apply when an objective's month is planned | Changes: "The bar for changing OKRs should be high." |

## Committed or aspirational

| Rule | Basis |
| --- | --- |
| Type set when the month is planned and kept to month end, even when a blocker appears mid-month | Changes: "The bar for changing OKRs should be high." A candidate's type is provisional: its key results, and which issues drive each, decide the type, and both are settled at planning. |
| Choose the type by intent | Playbook, trap 1. |
| Committed expects 1.0 and reads green or red | Playbook: "The expected score for a committed OKR is 1.0". Grading: "they're either green or red". |
| Aspirational expects about 0.7, with high variance, read on the colour bands | Playbook; Grading's 0.7–1.0 green, 0.4–0.6 yellow, 0.0–0.3 red. |
| Aspirational meets or exceeds what users would ask for | Playbook, trap 3. |
| Committed needs an issue per key result and no blocker that can't be worked in the title month | Departure: one person can commit only work already filed, with every blocker workable within the month. |
| An unknown path starts with a spike, outside committed objectives | Playbook: aspirational when the path is unclear (trap 1). Departure in the spike issue: the 2027-01 objective "Nothing I encrypt today can be decrypted by a future quantum computer" was committed on an unchecked path. |
| A title with no type letter is committed | Departure: default for milestones titled before titles carried a type letter. |
| Older key results keep their `— deliverable` or `— observation` suffix | Departure: running milestones need no rewrite. |

## Capacity and faults

| Rule | Basis |
| --- | --- |
| Committed objectives use most of the capacity; committed and aspirational together exceed it somewhat | Playbook, trap 4. |
| Capacity is the throughput of the three months before the one being planned, or of the months available | Changes: "Use what you've learned about your real capacity". Departure in the three-month window. |
| As many committed objectives as were titled with the month before the one being planned, or one more when every committed objective titled with that month scored 1.0 | Departure: a local limit on committing more. |
| Aspirational objectives that keep scoring 1.0 are aimed too low | Playbook's 0.7 expectation; Grading: "if you’re consistently scoring 100% on all your Aspirational OKRs – that’s sandbagging." |
| A fault that blocks ranked work and has been reported in two issues uses the free capacity | Playbook, trap 4 leaves capacity outside committed objectives. Departure in the two-report threshold: the `~/.cache` cleaner fault waited unranked through three reports. |
| A fault too large for the free capacity, or that returns after a fix, gets a service-level objective | Playbook, litmus tests: committed example "ensuring that a service meets its SLA". |

## Grading and reflection

| Rule | Basis |
| --- | --- |
| Score from each key result's own check; issues aren't evidence | Grading: "verify the score, with no debate"; Playbook: outcomes. |
| Objective score is the mean | Grading: "Each one counts equally toward the OKR score." |
| Dated `Scored` line kept; later grades add `Rescored` | Departure: keeps each month's score comparable when milestones stay open. |
| Committed miss gets a postmortem of the grading lesson's four questions, and an issue per change it names | Playbook: "requires a postmortem". Grading: the four questions. Departure in filing issues, and in tracing each obstacle to its cause: the 2026-11 and 2026-12 postmortems found work hidden by board status and a later-ranked blocker. |
| Aspirational objectives get a self-assessment; committed at 1.0 get no reflection | Grading pairs every grade with self-assessment and reflection. Departure: for one person, a postmortem is worth the time only after a committed miss. |
| Supporting milestones carry the canonical `Scored`, `Rescored`, and `Self-assessment` lines | Departure: GitHub shows each repository's milestone on its own, so a reader of a supporting milestone sees the objective's score without opening the canonical one. |

## GitHub mechanics

Blockers, assigning issues (including a candidate's), canonical and
supporting milestones, drift checks, and the presentation layout are
departures: they map OKRs onto GitHub milestones and the Inbox
project, which the sources don't cover.
