# Handoff brief: cv-t0-harness

Task: cv-t0-harness
Strategy: single
max_iterations: 3

## Goal

Build the verification harness in docs/agents/PLAN.md §S7. Every later task uses it to compile, render and diff the whole package against `main`. The rendered output of existing documents must not change.

## Scope

**Allowed paths**
- scripts/**
- tests/**
- .gitignore
- typst.toml (only its `exclude` list)
- .github/workflows/release.yml
- docs/agents/records/**

**Forbidden paths**
- modernpro-cv.typ, template/**, example_*.typ, legacy/**, assets/**
- README.md, CHANGELOG.md
- screenshots/**, thumbnail.png, bib.bib, my.secrets
- update.py, release.sh, publishUpdate.sh, localUpdate.sh
- docs/agents/PLAN.md, docs/agents/briefs/**, .agents/**

## Fixed decisions

- PLAN.md D1–D7 and §S7 apply as written.
- Tests use only the current 2.1.2 API; later tasks extend them.
- The tracked repo-root bib.bib may be used from tests, with `--root .`.
- Keep the existing tests/header-overflow.typ and its CI variants.

## Constraints

- Use Typst 0.15.1. There is no network, so use only packages already in the local cache (fontawesome 0.6.2 is cached).
- `scripts/check.sh`:
  - runs from the repository root, on macOS bash 3.2 and on ubuntu-latest
  - writes only under `.build/`
  - reads the package name and version from typst.toml
  - compiles the starters through the §S7 local package path recipe
- Typst warns about every unknown font family, even inside a fallback list.
- Keep the diff small. Do not leave commented-out code.

## Acceptance criteria

PLAN.md A1, A5 and A6, plus:
- `bash scripts/check.sh --diff main` reports zero changed pages for the documents that exist on `main`. The new test documents are reported as added.
- The record demonstrates that `--diff` catches a real difference: make a temporary one-line edit to a test document, then revert it by hand.
- The record also shows that `--ci` tolerates only unknown-font warnings.
- The CI validate step runs `bash scripts/check.sh --ci` after the version check.

## Verify commands

- bash scripts/check.sh
- bash scripts/check.sh --ci
- bash scripts/check.sh --png .build/png
- bash scripts/check.sh --diff main

## Deliverables

- The record, at the Record path the relay gives, in the RECORD.md format.
- One commit on the current branch `optimize/2026-11`, carrying the relay trailers.
- Do not switch branches, push or tag.

## Decisions needed

- Decide routine matters that fall within scope.
- For a scope, product or permission question: stop that item, continue with the rest, and list the question in the record.
- Stop at the iteration limit and record the work that remains.

## User approvals
