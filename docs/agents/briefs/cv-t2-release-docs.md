# Handoff brief: cv-t2-release-docs

Task: cv-t2-release-docs
Strategy: single
max_iterations: 3

## Goal

Implement docs/agents/PLAN.md §S6 to prepare modernpro-cv 2.2.0. This covers:
- the README, including documentation for C7
- the CHANGELOG
- the version bump
- the `compiler` field
- the screenshots and the thumbnail regenerated from the final code

## Scope

- Allowed paths:
  - README.md
  - CHANGELOG.md
  - typst.toml (version via update.py, `compiler` field)
  - modernpro-cv.typ (only the header block update.py writes, plus minimal fixes for defects found while documenting; list each fix in the record)
  - template/** (version imports from update.py, plus small clarity edits)
  - screenshots/*.png
  - thumbnail.png
  - tests/**
  - docs/agents/records/**
- Forbidden paths:
  - example_*.typ (except fixes required by the docs; list them)
  - legacy/**
  - assets/**
  - bib.bib
  - my.secrets
  - .github/**
  - release.sh, publishUpdate.sh, localUpdate.sh
  - update.py edits (running it is allowed)
  - docs/agents/PLAN.md, docs/agents/briefs/**, .agents/**

## Fixed decisions

- PLAN.md D1–D7.
- Run `python3 update.py 2.2.0`, then add `compiler = "0.15.0"` under `[package]`.
- The README keeps its existing structure and adds the following:
  - the bibliography limitation and the recommended pattern
  - `layout.paper` and a US Letter recipe
  - `options.date-format`
  - date-range normalisation
  - pagination behaviour

## Constraints

- All content stays fictional.
- Screenshots use the same documents, pages and pixel sizes as now: 1240×1754, and the thumbnail at 1844×2608. Render them with typst PNG export.
- check.sh must compile the starters against the 2.2.0 working tree through the local package path.
- Inspect your renders yourself. Save before/after PNGs of every regenerated screenshot to `.build/screens/cv-t2-release-docs/`.

## Acceptance criteria

PLAN.md A1–A6, plus:
- Every option added in t1 is documented, and every README code block compiles against 2.2.0.
- The CHANGELOG has a 2.2.0 entry.
- The version reads 2.2.0 everywhere update.py touches, and the `compiler` field is present.
- The screenshots and the thumbnail are regenerated from the final code.

## Verify commands

- bash scripts/check.sh
- bash scripts/check.sh --ci
- bash scripts/check.sh --png .build/png
- bash scripts/check.sh --diff main

## Deliverables

- The record, at the Record path the relay gives, in the RECORD.md format, with screenshot paths.
- One commit on `optimize/2026-11` with the relay trailers.
- Do not switch branches, push, tag or publish.

## Decisions needed

Decide routine matters within scope. For a scope, product or permission question:
- stop that item
- continue the rest
- list the question in the record

Stop at the iteration limit and record the remaining work.

## User approvals
