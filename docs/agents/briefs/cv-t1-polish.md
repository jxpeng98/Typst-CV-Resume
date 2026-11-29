# Handoff brief: cv-t1-polish

Task: cv-t1-polish
Strategy: single
max_iterations: 3

## Goal

Implement docs/agents/PLAN.md §S1–§S5. This resolves findings C1–C6 and C8:

- en dash in date ranges
- pagination that keeps entries together
- dates below labels in narrow columns
- the page counter shown only on multi-page CVs
- the "Last updated" date format
- PDF metadata
- `layout.paper`

## Scope

**Allowed paths**
- modernpro-cv.typ
- tests/**
- scripts/check.sh (only to add document variants)
- docs/agents/records/**

**Forbidden paths**
- template/**, example_*.typ, legacy/**, assets/**
- README.md, CHANGELOG.md, typst.toml
- screenshots/**, thumbnail.png, bib.bib, my.secrets
- .github/**
- update.py, release.sh, publishUpdate.sh, localUpdate.sh
- docs/agents/PLAN.md, docs/agents/briefs/**, .agents/**

## Fixed decisions

- PLAN.md D1–D7 and the shared contract.
- New options: `layout.paper` and `options.date-format`.
- Date normalisation applies only to string dates in the date rail, following the §S1 rule and examples exactly.
- Wide layouts and the masthead stay pixel-identical to `main`.

## Constraints

**Typst scoping**
- Set rules inside `if {}` blocks, helpers or `context` apply only within that block.
- Keep page set-up in `render-cv-page` and in both continuation-header branches.

**Measurement**
- Use `layout`/`measure` only where needed (narrow-column detection, short-entry height).
- The result must converge without layout warnings.

**Tests**
- Extend tests/stress-cv.typ with a `--input paper=us-letter` variant.
- Extend tests/two-column.typ for narrow awards.
- Extend tests/single-page.typ for the footer.

**Visual review**
- Inspect your renders yourself.
- Save before/after PNGs of these pages to `.build/screens/cv-t1-polish/`:
  - a page break inside a long CV
  - the two-column awards
  - the single-page footer
  - the us-letter first page
- No commented-out code.

## Acceptance criteria

PLAN.md A1–A6, plus:
- No entry header or single bullet is stranded across a page break in tests/stress-cv.typ.
- Narrow-column awards show the label on one or two lines and the date beneath it.
- "2016-2020" renders "2016–2020", while ISO dates are unchanged.
- A single-page CV shows no "1 / 1".
- "Last updated" renders like "29 November 2026".
- The PDF title and author are set.
- US Letter renders with the same masthead position.

## Verify commands

- bash scripts/check.sh
- bash scripts/check.sh --ci
- bash scripts/check.sh --png .build/png
- bash scripts/check.sh --diff main

## Deliverables

- The record at the relay Record path, in the RECORD.md format, with screenshot paths.
- One commit on `optimize/2026-11` with the relay trailers.
- Do not switch branches, push or tag.

## Decisions needed

Decide routine matters within scope. For a scope, product or permission question:
- stop that item
- continue the rest
- list the question in the record

Stop at the iteration limit and record the remaining work.

## User approvals
