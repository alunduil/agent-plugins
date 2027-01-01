# agent-plugins

alunduil's Claude Code plugins, installable on any host.

## Install

In Claude Code, add the marketplace, then install the plugins you
want:

```text
/plugin marketplace add alunduil/agent-plugins
/plugin install github@alunduil
/plugin install alunduil-workflow@alunduil
/plugin install docs@alunduil
/plugin install vale@alunduil
/plugin install threat-modeling@alunduil
/plugin install renovate@alunduil
/plugin install prek@alunduil
/plugin install refactoring@alunduil
```

## Plugins

- `github`: `create-issue` files an issue after checking for
  duplicates, `link-issues` relates issues and PRs with the right kind
  of link, and `work-issue` checks an issue is still current before
  starting it and finishes its PR with `refactor` and `review-prose`
  where those are installed. `create-pr` opens a draft PR with a short
  Summary/Gotchas/Verification body, and `review-pr` reviews a diff for
  what the repo's linters can't check.
- `alunduil-workflow`: alunduil's own conventions, such as running
  GitHub milestones as monthly objectives and key results (OKRs).
  `plan-milestone` plans each month's objectives, assigns their issues,
  and closes their milestones; `score-milestone` checks in on their key
  results weekly and, at month end, grades each key result against the
  check it names. The `require-draft-pr` hook keeps Claude's PRs drafts
  until alunduil marks them ready: it blocks a GitHub MCP call that
  opens a PR as ready or marks one ready. The `require-allowed-owner`
  hook blocks a GitHub MCP write to a repository outside alunduil's
  account and organizations.
- `docs`: `write-readme`, `write-contributing`, `write-adr`,
  `write-changelog`, and `write-docs` audit and write each kind of
  project document; `write-technical-prose` sets the register they
  share. `review-prose` has fresh subagents review the comments, docs,
  and names that a branch changes, plus the text the repo's merge
  keeps: the PR title and body, or the commit messages. It runs one
  round at a time, commits each round's fixes to the branch, stops
  when a round has nothing left to fix, and reports its findings on
  that text.
- `vale`: `configure-vale` sets up or audits a repo's Vale config and
  works through its findings, with a starter vocabulary in
  `accept.txt`.
- `threat-modeling`: `draw-data-flow-diagram` draws a system's data
  flows and trust boundaries in Mermaid, and `model-threats` walks that
  diagram through the STRIDE threat categories.
- `renovate`: `configure-renovate` writes or audits `renovate.json`,
  checking for dependencies that can never update yet look current.
- `prek`: the `lint-on-edit` hook runs the repo's prek hooks on each
  file Claude edits and returns any failure to Claude.
- `refactoring`: `refactor` applies Fowler's refactoring catalogue to
  the code and prose a branch changes, or files you name. It makes one
  commit per refactoring, repeating until a pass finds nothing to
  change. Run it before `review-prose`.

## Naming

Plugins are named after the technology or workflow they cover, except
`alunduil-workflow`, which holds conventions specific to alunduil. Skills
and hooks are verb phrases. Codex and Gemini CLI read skills in one
flat namespace, so names follow these rules:

1. A skill's name is unique across every plugin here and against
   Claude Code's built-in skills, so it repeats its plugin's noun
   where needed: `configure-vale` in `vale`.
2. Names follow the [Agent Skills specification](https://agentskills.io)
   and avoid Anthropic's reserved words, `claude` and `anthropic`.
3. A skill's name and description identify it without its plugin.
4. A name is fixed once published: the directory name is the skill's
   identity.
5. A skill depends only on its own files. It names no path under
   `~/.claude/`, and refers to its supporting files relative to
   itself.
6. A skill names a tool by what it does, with the Claude tool as one
   way to do it: "read the issue (`mcp__github__issue_read`, or `gh
   api` REST)".
7. A hook's logic lives in a script under its plugin's `scripts/`;
   `hooks/hooks.json` only wires the script to Claude Code.

## Develop

`mise install` installs the `prek` and `claude` versions `mise.toml`
pins. These commands run the checks CI runs:

```text
prek run --all-files
bats --recursive plugins/*/tests
```

A plugin's `evals/` directory holds `claude plugin eval` cases that run
a skill on fixture files and grade the result. CI doesn't run them,
because each run spends Claude usage. Run a plugin's cases with:

```text
claude plugin eval plugins/<plugin> --scaffold --ablation none --judge-model sonnet --allow-tools Bash Edit Write Agent
```

`--scaffold` runs each case's `scaffold.sh`, which builds the case's
fixture repository. With the default judge model, haiku, the
`review-prose` `llm` graders that read a file fail results that should
pass.

`.claude/settings.json` enables every plugin in this repo from the
published `alunduil` marketplace. Claude Code does not load a plugin
that only project settings enable until you install it. Add the
marketplace, then install each plugin that your user settings do not
enable:

```text
claude plugin marketplace add alunduil/agent-plugins
claude plugin install <plugin>@alunduil --scope project
```

Each plugin has two manifests with the same metadata:
`.claude-plugin/plugin.json` for Claude Code and `plugin.json` for
[Agent Plugins](https://agent-plugins.org). Edit both.
