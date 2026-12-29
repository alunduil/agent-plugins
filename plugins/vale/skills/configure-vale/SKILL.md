---
name: configure-vale
description: Audit, write, or revise .vale.ini, or work through vale findings on a repo. Use when adding Vale, troubleshooting silent passes or noisy findings, evolving config, or applying the suggestion → warning → error cleanup cascade after a vale run (interactive or prek failure). Applies the two-hook prek pattern (sync + lint), explicit Packages and per-format BasedOnStyles, scoping/ignores for false positives, and a shared accept.txt vocabulary.
---

# Configure Vale

Vale 3.x config keys, documented at <https://vale.sh/docs/keys/>:
`BasedOnStyles, BlockIgnores, CommentDelimiters, IgnoredClasses,
IgnoredScopes, MinAlertLevel, Packages, SkippedScopes, StylesPath,
TokenIgnores, Transform, Vocab`. Any other key is stale.

## Comply with firing rules

When a loaded rule fires, **rewrite the prose to comply**. A firing
rule usually flags a real style nit. Restoring a package default
typically costs zero current findings and often surfaces a legitimate
fix, such as `Microsoft.Contractions` catching `does not` → `doesn't`.

Demote (`= suggestion`), disable (`= NO`), or scope a rule only as a
last resort, when it is wrong for the project's writing style:

- `Microsoft.Dashes` wanting tight em-dashes in a project that spaces
  them.
- `Microsoft.HeadingColons` demanding sentence case after a colon where
  the ADR/Nygard convention differs.

Before silencing a rule, confirm it contradicts an intentional style
choice; inconvenience isn't enough. Judge each rule by its actual
per-finding cost, even when the issue frames Vale as noise ("Vale
fights writing, silence the noisy rules").

## Defaults

```ini
StylesPath = .vale/styles
MinAlertLevel = warning
Packages = Microsoft, proselint, alex
Vocab = <Project>

[*.md]
BasedOnStyles = Vale, Microsoft, proselint, alex
```

- `StylesPath` — relative to `.vale.ini`; `.vale/styles` keeps the tree
  hidden. Commit `<StylesPath>/config/vocabularies/`; gitignore the
  package subdirectories `vale sync` downloads into `<StylesPath>/`.
  Vale 3.x reads vocabularies from `<StylesPath>/config/vocabularies/`;
  Vale 2.x read them from `<StylesPath>/Vocab/`, so migrate that path.
- `MinAlertLevel` — `suggestion` (Vale default), `warning`, or `error`.
  Gates **display only**: Vale exits nonzero on any error-severity
  finding regardless of this setting. Set it to the lowest level to
  print on interactive `vale .` runs; pass `--minAlertLevel=error` in
  the lint hook to keep non-error noise out of hook output.
- `Packages` — comma-separated names from `vale-cli/packages`, URLs to
  a `.zip`, or local paths. Bare names that resolve: `Microsoft,
  Google, write-good, proselint, Joblint, alex, Readability, RedHat,
  AsciiDoc, OpenShiftAsciiDoc, Elastic, NoAnimalViolence` (style
  packages), plus `Hugo, MDX` (config packages that teach Vale
  non-standard markup and carry no rules). Local files under
  `<StylesPath>/` override packages; later `Packages` entries override
  earlier ones.
- `Vocab` — names the `<Project>` vocabulary directory (see
  Vocabularies). On greenfield, create it with `accept.txt` and
  `reject.txt`.
- `[*.md]` `BasedOnStyles` — **without a per-format section, no
  `Packages` rules run and Vale silently reports zero findings.** Add a
  section per linted format (`[*.{md,mdx}]`, `[*.rst]`). List the
  built-in `Vale` style so `Vale.Terms`, `Vale.Avoid`, and
  `Vale.Spelling` fire. Disable individual rules with `Style.Rule =
  NO`.

## Choosing Packages

The Defaults set (`Microsoft, proselint, alex`) suits technical docs,
READMEs, and Diátaxis pages. Add two disables for its known overlap:

```ini
proselint.Cliches = NO    # overlaps Microsoft.Terms
proselint.Spelling = NO   # Vale.Spelling owns this
```

Microsoft is the default base over Google. `Microsoft.Avoid` plus
`Microsoft.Terms` bans more terms than `Google.WordList`, defaults bans
to `error` to match the commit-time gate, and adds `Adverbs` and
`Wordiness` rules Google lacks. Every Google rule worth keeping
(Passive, Headings, We, FirstPerson, Acronyms, Contractions) duplicates
a Microsoft one (see Known overlaps).

**Long-form prose / blog.** Add `write-good` and `Readability`; disable
the duplicate Passive rule.

```ini
Packages = Microsoft, proselint, write-good, alex, Readability

[*.md]
BasedOnStyles = Vale, Microsoft, proselint, write-good, alex, Readability
Microsoft.Passive = NO    # write-good.Passive at warning is the keeper
Readability.FleschKincaid = YES
```

`Readability` scores grade level per file, not per finding; set its
thresholds in-file. `write-good` warns on passive where Microsoft only
suggests, and adds `ThereIs` and `Weasel` rules no other package has.
For British prose, pair it with the en_GB Hunspell pattern in
Troubleshooting.

**Short marketing copy / landing pages.** Use Google instead of
Microsoft: its sentence-case heading rule fires at `warning`, and its
`Slang` and `Will` rules suit the register. Omit proselint; it's too
noisy on short, punchy copy.

```ini
Packages = Google, alex

[*.{md,mdx}]
BasedOnStyles = Vale, Google, alex
```

**Job descriptions (`careers/*.md`).** Joblint adds 14 rules no other
package has (`Bro`, `Meritocracy`, `Visionary`, `Benefits`, …).

```ini
Packages = Microsoft, alex, Joblint

[careers/*.md]
BasedOnStyles = Vale, Microsoft, alex, Joblint
Joblint.Gendered = NO    # alex.Gendered substitutes; Joblint just blocks
```

### Known overlaps

Two packages that fire on the same span report duplicate findings under
different rule names. Load one of each pair unless deviating
intentionally:

- `Microsoft.Passive` ≈ `Google.Passive` ≈ `write-good.Passive` — same
  regex; same span fires 2–3×. Pick one (write-good warns; the others
  suggest).
- `Microsoft.Acronyms` ≡ `Google.Acronyms` — identical regex and exception list.
- `Microsoft.Headings` ≈ `Google.Headings` — same scope/match; Google at
  `warning` vs Microsoft's `suggestion`.
- `Microsoft.Contractions` and `Google.Contractions` both *prefer*
  contractions.
- `Microsoft.Avoid`/`Terms` ⊃ `Google.WordList`; `proselint.Cliches`
  overlaps both.
- `Microsoft.GenderBias` ≈ `Google.GenderBias` ≈ `proselint.GenderBias`
  — same direction, overlapping token lists.
- `Microsoft.Foreign` ≡ `Google.Latin` — both replace `e.g.`/`i.e.`.

### Deviation triggers

- Repo has `careers/` or hiring copy → add `Joblint`, scope via
  `[careers/*.md]`.
- Long-form blog or essays → add `Readability` + `write-good`; disable
  `Microsoft.Passive`.
- en_GB / en_AU / en_CA prose → vendor a Hunspell dictionary and
  disable `Vale.Spelling` (see Troubleshooting).
- Sentence-case headings wanted as blocking, not suggestion → swap
  `Microsoft` for `Google`, or keep Microsoft and lower the lint hook's
  threshold to `--minAlertLevel=warning` for that repo.
- External contributors with varied English fluency → relax most
  `proselint.*` rules (they default to `error`); keep `alex`, whose
  substitution suggestions teach rather than block.
- Inclusive-language gating only, no voice/tone friction → drop
  Microsoft/Google; load `alex` alone (~11 warnings, all actionable).
- Sentence-length nags are noise on non-tutorial prose → disable
  `Microsoft.SentenceLength` and use `Readability` for a document-level
  grade.

## Scoping & ignores

Package rules trip on inline code, tables, and technical strings.
Exclude that content and keep the rules enabled:

- `IgnoredScopes` — inline HTML tags Vale skips entirely. Defaults to
  `code, tt`. Add `kbd, var` if used.
- `SkippedScopes` — block HTML tags Vale skips. Defaults to `script,
  style, pre`. Add `figure, blockquote` for untrimmed quoted sources.
- `BlockIgnores` / `TokenIgnores` — regexes for block and inline content
  that has no HTML tag, such as fenced shell prompts and custom MDX
  directives. **Markdown, reStructuredText, AsciiDoc, Org only.** Put
  both inside a format section; at the top level Vale refuses to start
  with `E201: 'BlockIgnores' is a syntax-specific option`.
- `IgnoredClasses` — skips by HTML class, for linting rendered output.
- `CommentDelimiters` — comment markers Vale honours for `<!-- vale off
  -->` directives. Default `<!-- -->`; set to `{/* */}` for MDX where
  HTML comments don't render.
- `BasedOnStyles` is **additive across sections, not overriding**: a
  child block's `BasedOnStyles = X, Y` doesn't remove `Z` inherited from
  a broader block's `BasedOnStyles = X, Y, Z`. To silence a package
  inside a sub-block, disable each of its rules explicitly
  (`Readability.LIX = NO`).
- **Scope out machine-generated prose.** Auto-managed files
  (release-please `CHANGELOG.md`, changesets entries, towncrier
  fragments) are dense and structured by design. Add a `[CHANGELOG.md]`
  block that disables `Readability.*` and the stylistic `Microsoft.*`
  rules (`Contractions`, `FirstPerson`, `HeadingColons`, `Dashes`).

### What markdown tokenises as prose

The fix a finding admits (backticks, vocabulary, or rewording) depends
on what Vale reads as prose:

- **Link text is prose; destinations and autolinks aren't.** Vale
  tokenises a bare path used as link text into words split at hyphens,
  so
  `[scripts/truenas-takeout-extract.sh](../scripts/truenas-takeout-extract.sh)`
  fires `Vale.Terms` on `truenas` and `Microsoft.Wordiness` on
  `extract`. Backtick the link text to clear both. Paths need no
  `BlockIgnores`/`TokenIgnores` entry, because Vale never lints the
  destination.
- **YAML frontmatter is prose.** Vale lints every string field,
  including `description:`. Backticks there are literal characters, not
  a code span, so they exempt nothing, and neither `BlockIgnores` nor
  `TokenIgnores` reaches the block. Reword the field or add the term to
  `accept.txt`.

## Vocabularies

`Vocab = <Project>` enables two implicit rules sourced from
`<StylesPath>/config/vocabularies/<Project>/`:

- `accept.txt` → `Vale.Terms`.
- `reject.txt` → `Vale.Avoid`, which flags banned terms.

Both files take one case-sensitive regex per line, with `#` for
comments. Both rules need the built-in `Vale` style in `BasedOnStyles`.

Backticked tokens skip `Vale.Terms`, so backtick package IDs and code
symbols (`magpie-root`). Reserve `accept.txt` for terms that appear
unbackticked in prose.

This skill's directory ships a starter `accept.txt` with cross-repo
terms (project names, host tooling, languages) and the casing
convention in its header. On greenfield, copy it into
`<StylesPath>/config/vocabularies/<Project>/` and extend it per
project.

### Casing

`Vale.Terms` enforces the casing a pattern carries, so write each
pattern from the term's canonical form:

- **Canonical form carries a capital → bare literal.** `TrueNAS`,
  `Diátaxis`, `ADRs?`. A lowercase `diataxis` is then an error.
- **All-lowercase canonical form → `(?i)`.** The term's only casing
  variant is its sentence-initial capital, which is correct English. A
  literal `pre-commit` turns "Pre-commit hooks must pass" into an
  error. Fold inflections into the same pattern: `(?i)repos?`.
- **One entry per term.** Listing both `alunduil` and `Alunduil` makes
  Vale pick one canonical form and error on every use of the other.

## Validation (prek)

Two `id: vale` hooks: the first runs `vale sync` to install the
declared `Packages`, and the second lints.

```yaml
- repo: https://github.com/errata-ai/vale
  rev: <latest>
  hooks:
    - id: vale
      args: [sync]
      pass_filenames: false
    - id: vale
      args: [--output=line, --minAlertLevel=error]
```

- Run `sync` first. Without it, the declared packages are missing from
  the hook's cached env and the lint passes silently with zero
  findings.
- **Vendored styles → drop the sync hook.** When the repo commits its
  packages under `<StylesPath>/` and excludes that path from the hooks,
  `sync` has nothing to fetch.
- `--minAlertLevel=error` — overrides the file's `warning` level so
  hook output shows only the errors that block commits.
- GitHub resolves `errata-ai/*` repos to `vale-cli/*`, and vale.sh's
  canonical example uses `errata-ai/vale`. Both work; match the
  upstream docs and leave existing repos' references as they are.
- For prose-heavy repos, add `markdownlint-cli2` as a separate hook.
  Vale catches voice and usage; markdownlint catches structure (heading
  hierarchy, link syntax). They don't overlap.

## CI gate (diff-aware, reviewdog)

Vale exits nonzero only on error-severity findings, so under the lint
hook's `--minAlertLevel=error` warnings and suggestions accrete
silently. To gate warnings and errors *without* a checked-in baseline,
pipe vale JSON through reviewdog filtered to the lines the PR adds. New
warnings on those lines block; main's standing debt doesn't.

Pipeline: `vale --output=JSON <set>` → `jq` to rdjsonl → `reviewdog
-f=rdjsonl -filter-mode=added -fail-level=warning`.

```yaml
name: Vale

on:
  # added-lines needs a PR diff; the reporter needs PR context.
  pull_request:

permissions:
  contents: read
  checks: write          # github-pr-check writes a check run
  pull-requests: write

jobs:
  run:
    runs-on: ubuntu-24.04
    timeout-minutes: 10
    steps:
      - uses: actions/checkout@<sha> # v6
      - name: Install vale
        # Install vale the way the repo pins it; skip `vale sync` if styles are vendored.
        run: |
          mkdir -p "$HOME/.local/bin"
          script/install/vale --bin-dir "$HOME/.local/bin"
          echo "$HOME/.local/bin" >> "$GITHUB_PATH"
      - uses: reviewdog/action-setup@<sha> # v1.5.0
      - name: Run vale gate
        env:
          REVIEWDOG_GITHUB_API_TOKEN: ${{ secrets.GITHUB_TOKEN }}
        run: |
          vale --output=JSON <set> > vale.json || true
          # Crash guard: fail if vale emitted no valid JSON.
          jq -e . vale.json > /dev/null
          jq -c '
            to_entries[] | .key as $p | .value[] | {
              message: .Message,
              location: {
                path: $p,
                range: {
                  start: {line: .Line, column: .Span[0]},
                  end: {line: .Line, column: (.Span[1] + 1)},
                },
              },
              severity: ({
                error: "ERROR", warning: "WARNING", suggestion: "INFO"
              }[.Severity]),
              code: {value: .Check},
            }' vale.json \
            | reviewdog -f=rdjsonl -name=vale \
                -reporter=github-pr-check -filter-mode=added -fail-level=warning
```

- **End column** — reviewdog expects an exclusive end column, hence
  `Span[1] + 1`.
- **`-fail-level=warning`** fails on warnings **and** errors.
  Suggestions map to `INFO` and surface as non-blocking `notice`
  annotations; a PR whose only changed-line findings are suggestions
  concludes **`neutral`**, not failure.
- **`jq -e .` crash guard** — `|| true` swallows vale's exit code,
  which would let a crash pass as "no findings". The `jq -e` parse
  fails the step if `vale.json` isn't valid JSON.
- **`pull_request` only** — `-filter-mode=added` needs a diff, and
  `github-pr-check` needs PR context. Pushes to main rely on the lint
  hook's error gate alone.
- **`vale sync`** — add it as a step only when packages download at CI
  time; styles vendored under `<StylesPath>/` need none.
- **Reporter choice** — `github-pr-check` writes subtle check-run
  annotations (used above); `github-pr-review` posts visible threaded
  review comments. Both gate the same way; pick by the repo's tolerance
  for review noise.

**When warranted:** a check with *both* an exit-code gap (the tool won't
fail on the severity you care about) *and* real standing debt on main (a
whole-tree gate would be a wall of pre-existing findings). Vale's
warning and suggestion tiers have both. A linter that already fails on
the severity you care about and runs clean needs only its own gate.

## Cleanup cascade

Sweep findings from low tier to high: suggestions, then warnings, then
errors. Fixing a suggestion can introduce a new warning or error (a
reworded passive becomes a long sentence; an em-dash adjacent to a link
trips `Microsoft.Dashes` via tokenizer normalization), so each pass
catches what the previous one introduced. A suggestion that resurfaces
during a later pass is acceptable; a warning or error that resurfaces
isn't. To see the full backlog on `vale .`, set `MinAlertLevel =
suggestion` in-file; keep `--minAlertLevel=error` in the lint hook so
the cascade stays opt-in and never gates commits.

## Troubleshooting

- Start with `vale ls-config` when a file you expect to fail reports
  zero findings. It prints the resolved config (StylesPath, loaded
  styles, per-format sections).
- Zero findings with non-empty `Packages` means `vale sync` never ran,
  no `[*.<ext>]` section declares `BasedOnStyles`, or
  `$XDG_CONFIG_HOME/vale/.vale.ini` overrides a single-valued key. Vale
  loads global config *in addition to* project config: multi-valued
  keys merge, and the global value of a single-valued key wins.
- Excessive findings on a fresh setup come from `MinAlertLevel =
  suggestion` printing every nit. Raise it to `warning` in-file; keep
  `--minAlertLevel=error` in the lint hook.
- A `Packages` name that doesn't resolve has the wrong casing
  (`write-good` and `alex` lowercase; `Microsoft`, `Google`, `Joblint`,
  `Readability`, `RedHat` TitleCase) or lives outside
  `vale-cli/packages`; for the latter, use a URL.
- To debug which rules fired, pass `--filter` a CEL expression. Pass
  `--no-wrap` when piping output to grep or CI.
- **British English (en_GB).** `Vale.Spelling` is en_US. Vendor the
  `wooorm/dictionaries` en_GB Hunspell files under
  `<StylesPath>/Custom/`, declare a `Custom.Spelling` rule extending
  `spelling` with `dictionaries: [en_GB]`, and set `Vale.Spelling = NO`
  per format. Exemplar:
  `~/blog.alunduil.com/.vale/styles/Custom/Spelling.yml`.

## Procedure

1. Before editing, check each key you plan to write against
   `https://vale.sh/docs/keys/<field>/`. Memory and prior commits
   aren't authoritative: Vale 3.x changed several keys from 2.x.
2. Read `.vale.ini` if present. Note `StylesPath`, declared `Packages`,
   per-format `BasedOnStyles` blocks, and any `Vocab` references.
3. **Greenfield** — identify the project type (technical docs, long-form
   prose, marketing copy, job descriptions) and write `.vale.ini` from
   the matching Choosing Packages recipe, filling in `<Project>`. Copy
   the starter `accept.txt` from this skill's directory into
   `<StylesPath>/config/vocabularies/<Project>/`; add an empty sibling
   `reject.txt`. Add the two hooks to `.pre-commit-config.yaml`. Run
   `vale sync` locally to confirm packages resolve.
4. **Audit existing** — walk the Defaults block and flag drift:
   - `[*]` instead of `[*.<ext>]` (fires on code files without
     `CommentDelimiters`)
   - Silent passes from missing `BasedOnStyles`
   - Declared `Packages` without the `vale sync` hook
   - `Vocab` referenced from `.vale.ini` but missing on disk
   - Vale 2.x `<StylesPath>/Vocab/` path (migrate to
     `<StylesPath>/config/vocabularies/`)
   - Disabled rules without an inline comment explaining why
   - `MinAlertLevel = suggestion` driving hook noise
   - Packages loaded with known overlap (Microsoft + Google, Microsoft +
     write-good, proselint + write-good) without the duplicate-rule
     disables — see Choosing Packages
5. Surface findings and agree on scope before editing.
