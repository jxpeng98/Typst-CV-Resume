## Summary
Status: passed
Passed: 21
Failed: 0
Decisions needed:
- None
Commit: 539d5dd4dfbebb852145ef847180dfe56e6c19cd

## Changes

- **Version bump via `python3 update.py 2.2.0` + `compiler` field**:
  - `typst.toml`: Updated `version` to `"2.2.0"` and added `compiler = "0.15.0"` under `[package]`.
  - `modernpro-cv.typ`: Header block updated to `Version: 2.2.0` and `Date: 2026-11-29` (only the header lines written by `update.py`; no code changes needed).
  - `template/cv-single.typ` and `template/cv-double.typ`: Updated `#import "@preview/modernpro-cv:2.2.0": *`.
- `README.md`:
  - Updated all `@preview/modernpro-cv:2.2.0` references via `update.py`.
  - Documented narrow-column (`< 9 cm`) date stacking, string date-range en-dash normalisation (with ISO-date and content exceptions), and pagination behaviour under `## Academic content helpers`.
  - Added `options.date-format` (default `"[day] [month repr:long] [year]"`, verbatim explicit `date`) and single-page footer page-counter suppression under `### Hide or format the footer date`.
  - Added `### Switch to US Letter` recipe documenting `layout.paper`.
  - Added `paper`, `date-format`, and automatic PDF metadata (`title` / `author`, overridable with `#set document(...)`) under `## Advanced configuration`.
  - Documented C7 under `### BibTeX publications`: `#show bibliography: none` hides all bibliographies including `publication()`, so use either a `+ @key` citation list or `publication()` in one document, not both.
- `CHANGELOG.md`: Added `## [2.2.0] - 2026-11-29` covering all Added, Fixed, Changed, and Documentation items for C1–C8.
- **Regenerated previews from final 2.2.0 code** via `typst compile`:
  - `screenshots/cv-single.png` (`1240x1754`, 150 ppi from `example_single.typ`)
  - `screenshots/cv-double.png` (`1240x1754`, 150 ppi from `example_double.typ`)
  - `screenshots/cv-photo-{flat,material,liquid-glass,harmonious,classic}.png` (`1240x1754`, 150 ppi from `example_photo_styles.typ`)
  - `thumbnail.png` (`1844x2608`, 223 ppi from `example_single.typ`)

## Verification

- `bash scripts/check.sh` — **passed** (21 passed, 0 failed, 0 warnings; starters compiled against staged `.build/pkg/preview/modernpro-cv/2.2.0/`)
- `bash scripts/check.sh --ci` — **passed** (21 passed, 0 failed)
- `bash scripts/check.sh --png .build/png` — **passed** (21 passed, 0 failed; 27 PNG pages at 150 ppi)
- `bash scripts/check.sh --diff main` — **passed** (`9 changed, 11 added, 0 removed, 7 unchanged`; `main` rendered with 2.1.2 staged in `.build/ref-pkg/preview/modernpro-cv/2.1.2/`, working tree rendered with 2.2.0 staged in `.build/pkg/preview/modernpro-cv/2.2.0/`)
- **README code blocks**: Extracted and compiled all 18 `typst` fenced code blocks in `README.md` against staged `@preview/modernpro-cv:2.2.0` (`--package-path .build/pkg`) — **18 passed, 0 failed**, zero warnings.
- **CHANGELOG release-notes extraction**: Ran the `awk` extractor from `.github/workflows/release.yml` with `version="2.2.0"` — extracted `## [2.2.0] - 2026-11-29` cleanly.
- **Screenshot pixel sizes**: Verified via `magick identify` that all 7 `screenshots/*.png` are `1240x1754` and `thumbnail.png` is `1844x2608`.

## Screenshots

Before (2.1.2) and after (2.2.0) PNGs for all 8 regenerated preview images, visually inspected and saved under `.build/screens/cv-t2-release-docs/`:
- `.build/screens/cv-t2-release-docs/cv-single-before.png` / `.build/screens/cv-t2-release-docs/cv-single-after.png`
- `.build/screens/cv-t2-release-docs/cv-double-before.png` / `.build/screens/cv-t2-release-docs/cv-double-after.png`
- `.build/screens/cv-t2-release-docs/cv-photo-flat-before.png` / `.build/screens/cv-t2-release-docs/cv-photo-flat-after.png`
- `.build/screens/cv-t2-release-docs/cv-photo-material-before.png` / `.build/screens/cv-t2-release-docs/cv-photo-material-after.png`
- `.build/screens/cv-t2-release-docs/cv-photo-liquid-glass-before.png` / `.build/screens/cv-t2-release-docs/cv-photo-liquid-glass-after.png`
- `.build/screens/cv-t2-release-docs/cv-photo-harmonious-before.png` / `.build/screens/cv-t2-release-docs/cv-photo-harmonious-after.png`
- `.build/screens/cv-t2-release-docs/cv-photo-classic-before.png` / `.build/screens/cv-t2-release-docs/cv-photo-classic-after.png`
- `.build/screens/cv-t2-release-docs/thumbnail-before.png` / `.build/screens/cv-t2-release-docs/thumbnail-after.png`

## Regressions fixed / pre-existing issues

- Resolved C7 in documentation (`README.md` under `BibTeX publications`), completing all audit findings C1–C8 across tasks `cv-t0-harness` → `cv-t1-polish` → `cv-t2-release-docs`.
- No defects found in `modernpro-cv.typ` while documenting or compiling README snippets; no regressions introduced.

## Decisions needed

None.

## Commit hash

`539d5dd4dfbebb852145ef847180dfe56e6c19cd`
