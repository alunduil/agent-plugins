---
max_turns: 60
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write, Agent]
---

Review the prose on this branch with the review-prose skill, for one
round only: run the round, triage and apply its findings, then report
and stop. Leave the round uncommitted, because `.git` is read-only
here. The base branch is `main`. The repository has no remote and
keeps every commit message on merge, so the merge text is the branch's
commit messages. It has no sensors to run.
