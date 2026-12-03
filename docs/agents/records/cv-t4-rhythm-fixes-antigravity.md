## Summary
Status: passed
Passed: 26
Failed: 0
Decisions needed:
- None
Commit: d347bbceb33d0efc08abc66a899b5cf51b2679d4

## Changes

- `modernpro-cv.typ`: Applied the four §S9 spacing expressions (no new options, tokens, or layout keys; version stays 2.2.0):
  - `cv-rhythm("relaxed")` `section-gap`: `2.4em` -> `2em` (matching default).
  - Narrow `_entry-header` title → date gap: `v(0.6em)` -> `v(style.entry-row-gap)` (`0.3em` compact / `0.7em` default / `0.88em` relaxed).
  - Narrow `award` label → date gap: `v(0.6em)` -> `v(style.body-leading * 0.75)` (`0.315em` compact / `0.465em` default / `0.51em` relaxed).
  - Space after each `award`: `v(style.entry-row-gap, weak: true)` -> `v(style.list-spacing, weak: true)` (`0.48em` compact / `0.86em` default / `0.95em` relaxed; collapses with larger weak section gaps).
- `tests/two-column.typ`: Replaced the `>= 0.5em` narrow-award date assertion with two assertions on the first award: `label-to-date >= 0.3em` and `date-to-next >= 1.5 * label-to-date`. Kept the `detail-line` assertion unchanged.
- `README.md`:
  - Updated `"relaxed"` description under `## The four settings` to note it shares the default section gap and opens entries, rows, lines, and lists further.
  - Updated the note under `### Restore the 2.1 spacing` to state that awards and narrow-column dates keep the 2.2 layout.
- `CHANGELOG.md`: Updated the 2.2.0 `### Changed` list for the 2em relaxed section gap, list-spacing award separation, and preset-scaled narrow award (`body-leading * 0.75`) and entry (`entry-row-gap`) date gaps, and removed the stray blank line splitting the list.
- `screenshots/cv-double.png`: Regenerated from `example_double.typ` at 150 ppi (`1240x1754`). The other six previews and `thumbnail.png` were left untouched.

## Verification

- `bash scripts/check.sh` — **passed** (26 passed, 0 failed, 0 warnings)
- `bash scripts/check.sh --ci` — **passed** (26 passed, 0 failed)
- `bash scripts/check.sh --png .build/png` — **passed** (26 passed, 0 failed)
- `bash scripts/check.sh --diff adab59b` — **passed** (`6 changed, 0 added, 0 removed, 28 unchanged`):
  - Changed (6 — exact §S9 set): `example_double-1.png`, `template-cv-double-1.png`, `two-column-1.png`, `stress-cv-3.png`, `stress-cv-4.png` (`Academic Service` moves whole to page 4), `stress-cv-us-letter-3.png`.
  - Unchanged (28): all other pages, including `stress-cv` pages 1–2 and `stress-cv-us-letter` pages 1–2 (both pagination cases preserved).
- **Mastheads**: Top 250 rows at 150 ppi match `adab59b` pixel-for-pixel (`AE=0`) across all 26 first pages.
- **Previews and thumbnail**: `screenshots/cv-double.png` (`1240x1754`), all six untouched `screenshots/cv-*.png` (`1240x1754`), and `thumbnail.png` (`1844x2608`) match fresh renders pixel-for-pixel (`AE=0`).

### Measured gaps (150 ppi raster, 0.48 pt/px, dark-ink threshold 128)

| Measurement | Observed | Target (±1pt) |
| --- | --- | --- |
| Narrow award label → date (`two-column`, `example_double`, default) | 2.9–4.3pt | 2.9–4.3pt |
| Narrow award date → next award (`two-column`, `example_double`, default) | 8.2–8.6pt | 7.7–8.6pt |
| Wide award → next award (`stress-cv` A4 p3) | 6.2pt | 6.2–8.2pt |
| Wide award wrapped label line (`stress-cv` A4 p3) | 4.3pt (unchanged) | unchanged |
| Narrow entry title → date (`two-column` Education, default) | 5.3pt | ≈5.3pt |
| Narrow entry date → qualifier (`two-column` Education, default) | 6.7pt (unchanged) | unchanged |
| Relaxed narrow entry title → date (`two-column` Education, relaxed) | 6.7pt | ≈6.7pt |
| Relaxed content → section heading (`example_single` relaxed) | 17.8–18.2pt | 17.8–19.7pt |
| Compact narrow award label → date / date → next (`two-column` compact) | 1.4–3.4pt / 4.3–4.8pt | date closer to label |
| Compact narrow entry title → date / date → qualifier (`two-column` compact) | 1.0–2.4pt / 2.9pt | evenly spaced rows |

### One-page fit and free space above footer

- `example_single` (default): 1 page, **72.0pt** free (unchanged).
- `example_double` (default): 1 page, **175.2pt** free (unchanged).
- `example_photo_styles-flat` (default): 1 page, **94.1pt** free (unchanged).
- `example_single` (relaxed, untracked copy): **1 page** (down from 2 at `adab59b`), **29.8pt** free above footer (`>= 25pt`).
- `example_double` (relaxed, untracked copy): **1 page**, **137.3pt** free above footer.

The 2026-12-03 review measured two changes in the default single-page targets against `adab59b`. Both were accepted as exceptions to the §S9 footer-clearance criterion. Values count blank rows between the last body ink and the footer at 150 ppi, using a dark-ink threshold of 128.

| Target | Before | After | Change |
| --- | ---: | ---: | ---: |
| `template-cv-double` | 377.76pt | 379.20pt | +1.44pt |
| `two-column` | 129.60pt | 126.24pt | −3.36pt |

## Screenshots

Before (`adab59b`) and after PNGs visually inspected and saved under `.build/screens/cv-t4-rhythm-fixes/`:
- `.build/screens/cv-t4-rhythm-fixes/example_double-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/example_double-1-after.png`
- `.build/screens/cv-t4-rhythm-fixes/template-cv-double-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/template-cv-double-1-after.png`
- `.build/screens/cv-t4-rhythm-fixes/two-column-default-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/two-column-default-1-after.png`
- `.build/screens/cv-t4-rhythm-fixes/two-column-compact-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/two-column-compact-1-after.png`
- `.build/screens/cv-t4-rhythm-fixes/two-column-relaxed-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/two-column-relaxed-1-after.png`
- `.build/screens/cv-t4-rhythm-fixes/stress-cv-3-before.png` / `.build/screens/cv-t4-rhythm-fixes/stress-cv-3-after.png`
- `.build/screens/cv-t4-rhythm-fixes/stress-cv-4-before.png` / `.build/screens/cv-t4-rhythm-fixes/stress-cv-4-after.png`
- `.build/screens/cv-t4-rhythm-fixes/example_single-relaxed-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/example_single-relaxed-2-before.png` / `.build/screens/cv-t4-rhythm-fixes/example_single-relaxed-1-after.png`
- `.build/screens/cv-t4-rhythm-fixes/example_double-relaxed-1-before.png` / `.build/screens/cv-t4-rhythm-fixes/example_double-relaxed-1-after.png`

## Regressions fixed / pre-existing issues

- Resolved audit findings C12 (award grouping and preset-scaled narrow-column date gaps) and C13 (relaxed `example_single` overflowing onto a second page).
- All 26 standard targets kept their page counts. The two footer-clearance exceptions are recorded above.

### Acceptance follow-up on 2026-12-03

Codex reproduced the `layout: (list-spacing: auto)` failure on `d347bbc`: an award passed `auto` to `v()`, and entry pagination called `to-absolute()` on it. Commit `ada19c9bdd7dabf9a8307201a3fee16a3a551720` preserves Typst's automatic spacing for native lists and uses the current paragraph leading when a helper needs the gap of a tight list.

The existing enum regression now exercises the public configuration with a described entry. It also measures consecutive awards and detail lines at widths of 6cm and 12cm. The new assertions failed on the original commit and passed after the fix. The original single-award reproduction also compiled.

Typst 0.15.1 passed all 26 targets in strict, CI and PNG modes. All 34 rendered pages matched the reviewed `d347bbc` output pixel for pixel. Against `adab59b`, the same six pages changed, all 26 first-page masthead crops matched, and no pages were added or removed. The seven tracked screenshots, thumbnail and four compact/relaxed review renders matched fresh output.

## Decisions needed

None.

## Commit hash

`d347bbceb33d0efc08abc66a899b5cf51b2679d4`
