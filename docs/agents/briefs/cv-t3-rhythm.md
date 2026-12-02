# Handoff brief: cv-t3-rhythm

Task: cv-t3-rhythm
Strategy: single
max_iterations: 3

## Goal

Implement docs/agents/PLAN.md §S8 (findings C9–C11): a clearer vertical rhythm in the default and relaxed presets, separated detail lines and a larger narrow-column date gap, with tests, documentation and regenerated previews.

## Scope

**Allowed paths**
- modernpro-cv.typ
- tests/**
- README.md, CHANGELOG.md
- screenshots/*.png, thumbnail.png
- docs/agents/records/**

**Forbidden paths**
- template/**, example_*.typ, legacy/**, assets/**, bib.bib, my.secrets
- typst.toml, scripts/**, .github/**
- update.py, release.sh, publishUpdate.sh, localUpdate.sh
- docs/agents/PLAN.md, docs/agents/briefs/**, .agents/**

## Fixed decisions

- PLAN.md D2–D10 and the shared contract. D8 replaces D1 for vertical rhythm only.
- Use the exact §S8 values. Add no option, token or layout key.
- Work on the tip of `optimize/2026-11`. 76dbd5b is the render baseline for every comparison. The version stays 2.2.0.

## Constraints

**Reference prototype**

A prototype verified on 2026-12-02 changed only these parts of modernpro-cv.typ:
- `default-cv-style`: `section-gap: 2em`, `item-gap: 1.45em`, `body-leading: 0.62em`, `list-spacing: 0.86em`
- `oneline-title-item`: `context` plus `block(above: 0pt, below: style.list-spacing, …)` around the bold title and the content, without the trailing forced line break
- the narrow-column `v(0.32em)` in `_entry-header` and in `award`: now `v(0.6em)`

It passed all 26 harness targets in strict mode, with the page counts and masthead results in §S8. The relaxed `section-gap: 2.4em` was not prototyped; check it in a relaxed render.

**Typst spacing behaviour**
- A weak `v` collapses with adjacent weak spacing, and it replaces paragraph spacing even when it is smaller.
- Block `above`/`below` spacing adds to a strong `v`. That is why the detail-line block uses `above: 0pt`.

**Visual review**
- Inspect your renders yourself.
- Render example_single with `preset: "relaxed"` from an untracked copy under `.build/`.
- Save before/after PNGs to `.build/screens/cv-t3-rhythm/`:
  - example_single p1 and example_double p1
  - tests/two-column p1
  - stress-cv p1–p4
  - the relaxed render
  - the thumbnail
- No commented-out code.

## Acceptance criteria

PLAN.md A1, A2, A4–A7, plus:
- The measured gaps are within ±1pt of the §S8 targets. Record the values.
- Page counts and free space match §S8, with no other page-count change.
- The §S8 masthead check passes against 76dbd5b.
- The new two-column assertions pass, and stress-cv still exercises both pagination cases.
- The README restore recipe compiles and reproduces the 76dbd5b section, entry, line and list spacing of example_single.

## Verify commands

- bash scripts/check.sh
- bash scripts/check.sh --ci
- bash scripts/check.sh --png .build/png
- bash scripts/check.sh --diff 76dbd5b

## Deliverables

- The record at the relay Record path, in the RECORD.md format, with the measured values and screenshot paths.
- One commit on `optimize/2026-11` with the relay trailers.
- Do not switch branches, push or tag.

## Decisions needed

Decide routine matters within scope. For a scope, product or permission question:
- stop that item
- continue the rest
- list the question in the record

Stop at the iteration limit and record the remaining work.

## User approvals
