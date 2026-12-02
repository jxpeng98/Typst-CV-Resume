# Handoff brief: cv-t4-rhythm-fixes

Task: cv-t4-rhythm-fixes
Strategy: single
max_iterations: 3

## Goal

Implement docs/agents/PLAN.md §S9 (findings C12–C13). Awards separate like list items, narrow-column dates follow the preset, and the relaxed section gap returns to 2em. Include the tests, documentation and regenerated preview.

## Scope

**Allowed paths**
- modernpro-cv.typ
- tests/** (only tests/two-column.typ is expected to change)
- README.md, CHANGELOG.md
- screenshots/cv-double.png
- docs/agents/records/**

**Forbidden paths**
- template/**, example_*.typ, legacy/**, assets/**, bib.bib, my.secrets
- the other screenshots, thumbnail.png
- typst.toml, scripts/**, .github/**
- update.py, release.sh, publishUpdate.sh, localUpdate.sh
- docs/agents/PLAN.md, docs/agents/briefs/**, .agents/**

## Fixed decisions

- PLAN.md D2–D13 and the shared contract.
- Use the exact §S9 expressions. Express every new gap through the existing tokens, and add no option, token or layout key.
- Work on the tip of `optimize/2026-11`. adab59b is the render baseline for every comparison. The version stays 2.2.0.

## Constraints

**Reference prototype**

On 2026-12-02, a prototype changed four lines of modernpro-cv.typ at adab59b:
- line 72: relaxed `section-gap: 2em`
- line 307: the narrow `_entry-header` date gap, `v(style.entry-row-gap)`
- line 538: the narrow `award` date gap, `v(style.body-leading * 0.75)`
- line 556: the space after each award, `v(style.list-spacing, weak: true)`

With the old two-column date assertion relaxed, the prototype passed all 26 targets in strict mode. It changed exactly the pages §S9 lists.

**Typst spacing behaviour**
- The award's trailing weak `v` collapses with the larger weak gap above a following section heading, so section spacing does not change.

**Visual review**
- Inspect your renders yourself.
- Render these from untracked copies under `.build/`:
  - tests/two-column.typ with `preset: "compact"` and with `preset: "relaxed"`
  - example_single and example_double with `preset: "relaxed"`
- Save before/after PNGs to `.build/screens/cv-t4-rhythm-fixes/`:
  - example_double p1 and template-cv-double p1
  - two-column p1 in all three presets
  - stress-cv p3
  - every page of relaxed example_single
- No commented-out code.

## Acceptance criteria

PLAN.md A1–A6 and A8, plus:
- The measured gaps are within ±1pt of the §S9 targets. Record the values, including compact and relaxed.
- Only the pages §S9 lists change against adab59b. Page counts and the free space of one-page documents stay the same.
- The top 250 rows at 150 ppi match adab59b on every first page.
- The new two-column assertions pass, the detail-line assertion is unchanged, and stress-cv still exercises both pagination cases.
- Relaxed example_single fits on one page with at least 25pt above the footer.
- cv-double.png matches a fresh render. The other six previews and thumbnail.png are unchanged and still match fresh renders.

## Verify commands

- bash scripts/check.sh
- bash scripts/check.sh --ci
- bash scripts/check.sh --png .build/png
- bash scripts/check.sh --diff adab59b

## Deliverables

- The record, in the RECORD.md format, with the measured values and screenshot paths. Write it to the relay Record path, or to `docs/agents/records/cv-t4-rhythm-fixes-<agent>.md` when the task runs outside the relay.
- One commit on `optimize/2026-11` with the A6 trailers. If the agent is not Antigravity, also add `Executed-by:`.
- Do not switch branches, push or tag.

## Decisions needed

Decide routine matters within scope. For a scope, product or permission question:
- stop that item
- continue the rest
- list the question in the record

Stop at the iteration limit and record the remaining work.

## User approvals

