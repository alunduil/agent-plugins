# agent-plugins

alunduil's Claude Code plugins, installable on any host.

## Install

In Claude Code:

```text
/plugin marketplace add alunduil/agent-plugins
/plugin install milestones@alunduil
```

## Plugins

- `milestones`: runs GitHub milestones as monthly OKRs.
  `plan-milestone` writes, assigns, and closes them; `score-milestone`
  scores their key results against each one's check.
- `github-issues`: `create-issue` files an issue after checking for
  duplicates, `link-issues` picks and applies the right relationship,
  and `work-issue` checks an issue is still current before starting it.
- `pull-requests`: `create-pr` opens a draft PR with a short
  Summary/Gotchas/Verification body, and `review-pr` reviews a diff for
  what the repo's linters can't check. The `require-draft-pr` hook
  blocks a GitHub MCP call that would open a PR as ready, or mark one
  ready.
- `docs`: `write-readme`, `write-contributing`, `write-adr`,
  `write-changelog`, and `write-docs` audit and write each kind of
  project document; `write-technical-prose` sets the register they
  share.
- `vale`: `configure-vale` sets up or audits a repo's Vale config and
  works through its findings, with a starter vocabulary in
  `accept.txt`.
- `security-modeling`: `draw-data-flow-diagram` draws a system's data
  flows and trust boundaries in Mermaid, and `model-threats` walks that
  diagram with STRIDE.
- `renovate`: `configure-renovate` writes or audits `renovate.json`,
  checking for dependencies that can never update yet look current.
- `prek`: the `lint-on-edit` hook runs the repo's prek hooks on each
  file Claude edits and returns any failure to Claude.
