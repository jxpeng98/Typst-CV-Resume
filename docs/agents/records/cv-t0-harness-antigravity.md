## Summary
Status: passed
Passed: 20
Failed: 0
Decisions needed:
- None
Commit: ce76d3c3e8933859b68e3e7ecd5e9ece177d5ec4

## Changes

- `scripts/check.sh` (new, executable): Bash 3.2 and Ubuntu-compatible verification harness writing exclusively under `.build/`. Reads package `name` and `version` from `[package]` in `typst.toml`, stages `modernpro-cv.typ`, `typst.toml`, and `template/` under `.build/pkg/preview/<name>/<version>/` for `--package-path`, and compiles all 20 targets (examples, all 5 photo styles, all 3 `tests/header-overflow.typ` CI variants, all 3 `legacy/` documents with `--root .`, both `template/cv-*.typ` starters, and the 4 new test documents including the `us-letter` variant of `stress-cv`). Supports `--ci` (tolerating only Typst `unknown font family` warnings), `--png DIR` (150 ppi `DIR/<doc>-<page>.png`), and `--diff REF` (`git archive` into `.build/ref/`, ImageMagick `magick compare -metric AE` plus dimension checks, diff PNGs under `.build/diff/`).
- `tests/stress-cv.typ` (new): Three-page fictional academic CV (2.1.2 API) covering wrapping position titles beside the date rail, ASCII-hyphen date ranges (`20XY - present`, `Sep 2019--Jun 2021`, `2016-2020`, `Jan 2015-Aug 2016`) plus an ISO date (`2026-11`), awards with date ranges, `+ @key` publications citing tracked `bib.bib` with a hidden bibliography, skills, ten short teaching entries, and `--input paper=us-letter`.
- `tests/two-column.typ` (new): Two-column (`columns: 2`) fictional CV with four awards and multiple entries in the narrow left column.
- `tests/single-page.typ` (new): One-page fictional CV with `last-updated: true` and `page-count: true` to exercise single-page footer behaviour (C4).
- `tests/publication-helper.typ` (new): Standalone test for `#publication(path("../bib.bib"), "chicago-author-date")` using tracked `bib.bib`.
- `.gitignore`: Added `.build/`.
- `typst.toml`: Added `"/tests/"` and `"/scripts/"` to `[package].exclude`.
- `.github/workflows/release.yml`: Kept the tag/version check and replaced individual compile lines with `bash scripts/check.sh --ci`.

## Verification

All configured verify commands passed under both `bash` and macOS `/bin/bash` (GNU bash 3.2.57) with Typst 0.15.1 and ImageMagick 7.1.2-32:

- `bash scripts/check.sh` — **passed** (20 passed, 0 failed, 0 warnings)
- `bash scripts/check.sh --ci` — **passed** (20 passed, 0 failed)
- `bash scripts/check.sh --png .build/png` — **passed** (20 passed, 0 failed; 25 PNG pages rendered at 150 ppi)
- `bash scripts/check.sh --diff main` — **passed** (20 working-tree targets passed; 15 reference documents rendered from `main`; `0 changed, 9 added, 0 removed, 16 unchanged`)
  - Added pages (all from the 4 new test documents): `publication-helper-1.png`, `single-page-1.png`, `stress-cv-1.png`, `stress-cv-2.png`, `stress-cv-3.png`, `stress-cv-us-letter-1.png`, `stress-cv-us-letter-2.png`, `stress-cv-us-letter-3.png`, `two-column-1.png`.
- `/bin/bash scripts/check.sh` (and `--ci`, `--png .build/png`, `--diff main`) — **passed** (identical 20 passed, 0 failed; `0 changed, 9 added, 0 removed, 16 unchanged`).

### `--diff` sensitivity check (temporary one-line edit, reverted by hand)

- Edited `tests/header-overflow.typ` line 37 (`Body begins here.` -> `Body begins here (diff probe).`) and ran `bash scripts/check.sh --diff main`:
  - `changed: header-overflow-1.png (AE=290.11 (0.000133386))`
  - `changed: header-overflow-inline-1.png (AE=290.07 (0.000133368))`
  - `changed: header-overflow-rail-1.png (AE=290.156 (0.000133407))`
  - `Diff summary (vs main): 3 changed, 9 added, 0 removed, 13 unchanged`
  - Diff PNGs written to `.build/diff/header-overflow-1.png`, `.build/diff/header-overflow-inline-1.png`, `.build/diff/header-overflow-rail-1.png`.
- Reverted `tests/header-overflow.typ` by hand (`git diff tests/header-overflow.typ` empty) and re-ran `bash scripts/check.sh --diff main`: returned `0 changed, 9 added, 0 removed, 16 unchanged`.

### `--ci` warning-filter check

- `TYPST_IGNORE_SYSTEM_FONTS=true bash scripts/check.sh` (strict mode, no `--ci`) — **failed as expected** (0 passed, 20 failed, exit code 1) on `warning: unknown font family: ...` across all 20 targets.
- `TYPST_IGNORE_SYSTEM_FONTS=true bash scripts/check.sh --ci` — **passed as expected** (20 passed, 0 failed, exit code 0), tolerating only `unknown font family` warnings.
- Temporarily added a non-converging context line to `tests/single-page.typ` (`#context { let p = counter(page).get().first(); if calc.rem(p, 2) == 1 { pagebreak() } }`):
  - `bash scripts/check.sh --ci` — **failed as expected** (19 passed, 1 failed, exit code 1) with `[FAIL] single-page (disallowed warning in --ci mode)` reporting `warning: document did not converge within five attempts` and `warning: value of the page counter did not converge`.
  - `TYPST_IGNORE_SYSTEM_FONTS=true bash scripts/check.sh --ci` — **failed as expected** (19 passed, 1 failed, exit code 1), ignoring the `unknown font family: pt serif` warning while failing on the convergence warnings.
- Reverted `tests/single-page.typ` by hand and re-ran all verify commands cleanly.

## Screenshots

Rendered new test pages (150 ppi), visually inspected and archived under `.build/screens/cv-t0-harness/` (also in `.build/png/`):
- `.build/screens/cv-t0-harness/stress-cv-1.png`
- `.build/screens/cv-t0-harness/stress-cv-2.png`
- `.build/screens/cv-t0-harness/stress-cv-3.png`
- `.build/screens/cv-t0-harness/stress-cv-us-letter-1.png`
- `.build/screens/cv-t0-harness/stress-cv-us-letter-2.png`
- `.build/screens/cv-t0-harness/stress-cv-us-letter-3.png`
- `.build/screens/cv-t0-harness/two-column-1.png`
- `.build/screens/cv-t0-harness/single-page-1.png`
- `.build/screens/cv-t0-harness/publication-helper-1.png`

## Regressions fixed / pre-existing issues

- No regressions introduced: all 16 rendered pages from documents existing on `main` are pixel-identical (`0 changed, 0 removed, 16 unchanged`).
- ImageMagick `magick compare -metric AE` compares only overlapping regions when two images have different dimensions and can return `0` if the overlap matches; `scripts/check.sh` also checks `magick identify -format '%wx%h'` so paper-size changes (e.g., A4 vs US Letter in later tasks) are always caught as `changed`.
- Pre-existing issues documented in `docs/agents/PLAN.md` (C1–C8, e.g. narrow-column award wrapping in `two-column-1.png` and `1 / 1` footer in `single-page-1.png`) are intentionally reproduced by the new baseline tests for `cv-t1-polish`.

## Decisions needed

None.

## Commit hash

`ce76d3c3e8933859b68e3e7ecd5e9ece177d5ec4`
