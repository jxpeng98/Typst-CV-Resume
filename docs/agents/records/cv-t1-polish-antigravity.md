## Summary
Status: passed
Passed: 21
Failed: 0
Decisions needed:
- None
Commit: 17c5d47ccf0e16c663693f0c23885dba32e0b21e

## Changes

- `modernpro-cv.typ`:
  - **§S1 Date rail typography (C3)**: Added `_normalize-date()` applied to string dates in `_entry-header` (covering `education`, `project`, `job`/`experience`, `twoline-item`/`entry`) and `award`. Normalises `-` / `--` (dropping surrounding spaces) between four-character years (`\d{2}[0-9A-Z]{2}`), optional preceding month names/abbreviations, and `present`/`Present`/`now`/`Now`/`today`/`Today`/`current` to an en dash (`–`), while leaving ISO dates (`"2026-11"`, `"20ZZ-01-01"`) and content values untouched.
  - **§S2 Pagination (C1)**: Added `_keep-list-items()` and `_entry-block()`. Individual `list` and `enum` items wrap their body in `block(breakable: false)` while preserving pixel-identical native list rendering. Short entries (~6 rendered lines or fewer) move whole to the next page; longer entries keep their header sticky to the first detail line and break only between bullets. Description-less entries set `sticky: false` so consecutive short entries do not chain across page breaks, while `section()` headings remain sticky to their first entry.
  - **§S3 Narrow columns (C2)**: When available width is `< 9cm` (e.g., left column of `columns: 2`), `award` and `_entry-header` stack the date on its own small, muted, left-aligned line beneath the label/title (`v(0.32em)`). Wide layouts (`>= 9cm`) render unchanged, with weak trailing spacing preserved outside `layout(...)`.
  - **§S4 Footer and dates (C4, C8)**: `cv-footer()` checks `counter(page).final().first() > 1` so the page counter is suppressed on one-page CVs in both continuation-header modes. Added `options.date-format` defaulting to `"[day] [month repr:long] [year]"` (e.g. `"29 November 2026"`) while keeping explicit `options.date` / `date` strings verbatim.
  - **§S5 Metadata and paper (C5, C6)**: Added `layout.paper` (default `"a4"`) applied across every page set-up path in `render-cv-page` (both continuation-header branches), preserving the 2.2cm left / 2cm top masthead distance on every paper size. Added `_plain-text()` and `context { set document(...) }` in `cv()` setting PDF title `"<Name> — Curriculum vitae"` and author `"<Name>"` only when not already overridden by user `set document`.
- `tests/stress-cv.typ`: Switched to `layout: (paper: paper)` for `--input paper=us-letter`, placed a short 2-bullet entry (`Junior Policy Analyst in Synthetic Civic Audits`) across the A4 page 1→2 boundary to exercise C1/§S2, and added assertions for A4/US Letter dimensions, masthead top-left geometry, PDF metadata, entry-header/bullet/short-entry pagination invariants, and §S1 date-range normalisation examples.
- `tests/two-column.typ`: Tightened narrow-column awards and added assertions verifying each narrow-column award wraps to at most two lines, single-page fit, and PDF metadata.
- `tests/single-page.typ`: Uses default `options.date-format` (verifying `"Last updated: 29 November 2026"` and suppressed `"1 / 1"`), added `--input continue-header=false` support, and asserted single-page count and PDF metadata.
- `scripts/check.sh`: Added the `single-page-no-continue` document variant (`tests/single-page.typ --input continue-header=false`).

## Verification

- `bash scripts/check.sh` — **passed** (21 passed, 0 failed, 0 warnings)
- `bash scripts/check.sh --ci` — **passed** (21 passed, 0 failed)
- `bash scripts/check.sh --png .build/png` — **passed** (21 passed, 0 failed; 27 PNG pages at 150 ppi)
- `bash scripts/check.sh --diff main` — **passed** (`9 changed, 11 added, 0 removed, 7 unchanged`)
  - Unchanged (7): `header-overflow-1.png`, `header-overflow-inline-1.png`, `header-overflow-rail-1.png`, `legacy-example-single-1.png`, `legacy-example-single-2.png`, `legacy-example-double-1.png`, `legacy-coverletter-1.png`.
  - Changed (9 — all intended by §S1/§S3/§S4):
    - `example_single-1.png` (AE=595): en dashes in dates + `"1 / 1"` removed from single-page footer.
    - `example_photo_styles-{classic,flat,glass,harmonious,material}-1.png` (AE=594–597): en dashes in dates + `"1 / 1"` removed.
    - `example_double-1.png` (AE=11966): narrow left-column awards date-below-label + en dashes + `"1 / 1"` removed.
    - `template-cv-single-1.png` (AE=521): en dashes + `"29 November 2026"` default date + `"1 / 1"` removed.
    - `template-cv-double-1.png` (AE=4578): narrow left-column award date-below-label + en dashes + `"29 November 2026"` + `"1 / 1"` removed.
  - Added (11): `publication-helper-1.png`, `single-page-1.png`, `single-page-no-continue-1.png`, `stress-cv-{1,2,3}.png`, `stress-cv-us-letter-{1,2,3,4}.png`, `two-column-1.png`.
- **Masthead pixel identity (A3)**: Cropped top `1240x250+0+0` of all 9 changed pages vs `main` with `magick compare -metric AE` -> `AE=0 (0)` on every single one.
- **Paper dimensions (150 ppi)**: `stress-cv-1.png` = `1240x1754` (A4), `stress-cv-us-letter-1.png` = `1275x1650` (US Letter), masthead top-left verified identical via Typst position assertions.
- **PDF metadata inspection**: Verified `/Title` (`Dr. Nova Placeholder — Curriculum vitae`, and `Your Name — Curriculum vitae` for starters) and `/Author` in compiled `.build/pdf/*.pdf` files, and verified user `#set document(title: "Custom CV Title", author: "Custom Author")` overrides both fields cleanly.

## Screenshots

Before (2.1.2 `main`) and after (2.2.0 working tree) PNGs captured and visually inspected under `.build/screens/cv-t1-polish/`:
- Page break inside a long CV (C1/§S2 — `Junior Policy Analyst` split across page 1→2 before, moves whole to page 2 after):
  - `.build/screens/cv-t1-polish/stress-cv-1-before.png`
  - `.build/screens/cv-t1-polish/stress-cv-2-before.png`
  - `.build/screens/cv-t1-polish/stress-cv-1-after.png`
  - `.build/screens/cv-t1-polish/stress-cv-2-after.png`
- Two-column narrow awards and entries (C2/§S3):
  - `.build/screens/cv-t1-polish/two-column-1-before.png`
  - `.build/screens/cv-t1-polish/two-column-1-after.png`
- Single-page footer (C4/C8/§S4 — `"1 / 1"` removed, `"Last updated: 29 November 2026"`):
  - `.build/screens/cv-t1-polish/single-page-1-before.png`
  - `.build/screens/cv-t1-polish/single-page-1-after.png`
- US Letter first page (C6/§S5 — `layout.paper: "us-letter"` with unchanged masthead geometry):
  - `.build/screens/cv-t1-polish/stress-cv-us-letter-1-before.png`
  - `.build/screens/cv-t1-polish/stress-cv-us-letter-1-after.png`

## Regressions fixed / pre-existing issues

- Resolved audit findings C1, C2, C3, C4, C5, C6, and C8 with zero compiler/layout convergence warnings and zero masthead regressions (`AE=0` vs `main`).
- Fixed an incidental pagination quirk where description-less entries inherited `sticky: true` on `_entry-header`, which previously caused consecutive description-less entries (e.g., short teaching lists) to stick together across page breaks.
- C7 (documentation of `#show bibliography: none` vs `publication()`) and §S6 docs/screenshots/version bump remain for `cv-t2-release-docs`.

## Decisions needed

None.

## Commit hash

`17c5d47ccf0e16c663693f0c23885dba32e0b21e`
