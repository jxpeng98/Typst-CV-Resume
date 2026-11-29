# Project plan: modernpro-cv 2.2.0

## Goal

Polish the details and usability of modernpro-cv without changing its design language, and keep it the visual twin of modernpro-coverletter.

Work happens on the local branch `optimize/2026-11` (base `main` @ e59cd87). Typst 0.15.1 is the reference compiler. Agents never push, tag or publish.

## Audit findings

| ID | Finding | Where (base commit) |
| --- | --- | --- |
| C1 | Entries split across pages: in a long CV the second bullet of the last entry on page 1 moves to the top of page 2 | `_entry-header` 186-239, `_entry-description`, `_entry-finish` |
| C2 | In `columns: 2`, the date next to an `award` label squeezes the label in the narrow left column, so one award wraps to 3–4 lines | `award` 372-388 |
| C3 | Date ranges are written with ASCII hyphens ("2016-2020", "20XY-present") in the starters, examples and README | template/*.typ, example_*.typ |
| C4 | A single-page CV still shows "1 / 1" in the footer | `cv-footer` 738-752 |
| C5 | No PDF metadata: the PDF title and author are empty | `cv()` |
| C6 | The paper size is fixed to Typst's default A4, and there is no documented US Letter option | `render-cv-page` |
| C7 | `#show bibliography: none`, needed for `+ @key` lists, also hides `publication()` output, and this is undocumented | README "BibTeX publications" |
| C8 | "Last updated" shows an ISO date from `datetime.today().display()`, while the letter uses "[day] [month repr:long] [year]" | `resolve-cv-config` 641-644 |

## Decisions

- D1 Keep the current design: tokens, masthead, header modes, rhythm presets, photo styles. No new themes.
- D2 Follow the shared contract below. It is identical in the modernpro-coverletter plan.
- D3 The API stays non-breaking. The 2.1.x flat and grouped APIs keep working, and explicit user values beat new defaults. The release is version 2.2.0.
- D4 `legacy/` stays untouched and must keep compiling.
- D5 No new package dependencies. fontawesome 0.6.2 stays. There is no network, so do not upgrade packages.
- D6 `update.py` may be run but not edited. Do not touch `release.sh`, `publishUpdate.sh`, `localUpdate.sh` or `my.secrets`.
- D7 All sample content stays fictional.

## Shared contract (CV and letter)

- Tokens:
  - colours: ink #1f2933, muted #667085, accent #1e3a5f, rule #dde3ea
  - font: ("PT Serif", "Libertinus Serif")
  - margins: 2.2cm left/right, 2cm top
  - masthead geometry and header modes are unchanged at the default settings
- `layout.paper` accepts any Typst paper name and defaults to "a4". The masthead keeps the same distance from the top-left corner on every paper.
- PDF metadata comes from the plain text of `profile.name` via `set document`:
  - CV: title "<Name> — Curriculum vitae"
  - letter: title "<Name> — Cover letter"
  - statement: title "<Name> — <statement title>"
  - author: "<Name>"
  - users can still override this with their own `set document`
- The default date format is "[day] [month repr:long] [year]".
- The page counter "n / N" appears only when the document has N > 1 pages.
- The duplicated masthead/contact code is not refactored in this round.

## Design specification

### S1 Date rail typography (C3)

Every helper that prints a date in the right-hand rail (the `_entry-header` family and `award`) normalises string dates as follows.

**Rule**
- An ASCII hyphen or double hyphen between two date-like tokens becomes an en dash. Any spaces around it are dropped.
- A date-like token is one of:
  - a four-character year: two digits followed by two digits or uppercase letters, so placeholders like "20XY" count
  - such a year preceded by a month name or abbreviation
  - present, Present, now, Now, today, Today, current
- ISO-style dates such as "2026-11" or "2026-11-29" stay untouched, and so do content values.

**Examples**

| Input | Output |
| --- | --- |
| "2016-2020" | "2016–2020" |
| "20XY - present" | "20XY–present" |
| "Sep 2019--Jun 2021" | "Sep 2019–Jun 2021" |
| "2026-11" | unchanged |
| "20ZZ-01-01" | unchanged |

**Docs**
- Starters and examples keep their plain hyphens, which demonstrates the normalisation. The README mentions it.

### S2 Pagination (C1)

- An entry header never ends a page without its first detail line.
- A single bullet never splits across pages.
- An entry of about 6 rendered lines or fewer moves whole to the next page.
- A longer entry may break only between bullets.
- Section headings stay with their first entry. They are already sticky; keep that.

### S3 Narrow columns (C2)

- When the available width is below about 9cm (for example the left column of `columns: 2`), `award` and the entry rails put the date on its own line under the label. That line is small, muted and left-aligned.
- Wide layouts render exactly as before.

### S4 Footer and dates (C4, C8)

- The footer shows the page counter only when the document has more than one page. This applies in both continuation-header modes.
- The new `options.date-format` controls "Last updated" and defaults to "[day] [month repr:long] [year]". An explicit `options.date` or `date` string is shown verbatim.

### S5 Metadata and paper (C5, C6)

- These follow the shared contract. Apply `layout.paper` to every page set-up path (both continuation-header branches).

### S6 Documentation and release

- README:
  - the C7 limitation, and the recommended pattern: use either a `+ @key` list or `publication()` in one document, not both
  - the new options `layout.paper` and `options.date-format`
  - the date-range normalisation and the pagination behaviour
- CHANGELOG: an `## [2.2.0] - <date>` entry.
- Screenshots: regenerate screenshots/cv-single.png, cv-double.png and cv-photo-*.png (1240×1754, 150 ppi) and thumbnail.png (1844×2608), from the same example documents and pages as now.
- Version: run `python3 update.py 2.2.0`, then add `compiler = "0.15.0"` to `[package]` in typst.toml.

### S7 Verification harness

`scripts/check.sh` is a bash script that needs only typst, plus ImageMagick `magick` for `--diff`.

**Compile mode (default)**
- Compiles every document to `.build/pdf/`:
  - example_single.typ and example_double.typ
  - example_photo_styles.typ, for each `--input photo-style=` value: flat, material, glass, harmonious, classic
  - tests/header-overflow.typ, in the three variants CI uses today
  - legacy/*.typ documents, with `--root .`
  - template/cv-single.typ and template/cv-double.typ
  - the new tests below
- Template starters compile against the working tree: copy modernpro-cv.typ, typst.toml and template/ to `.build/pkg/preview/modernpro-cv/<version>/`, then pass `--package-path .build/pkg`.
- Fails on any error. Also fails on any warning, unless `--ci` is given; `--ci` tolerates only `unknown font family` warnings.

**Options**
- `--png DIR` also renders every page to `DIR/<doc>-<page>.png` at 150 ppi.
- `--diff REF`:
  - renders REF (exported with `git archive` into `.build/ref/`) and the working tree
  - compares the pages with `magick compare -metric AE`
  - writes diff images to `.build/diff/`
  - prints changed, added and removed pages
  - never touches tracked files

**New tests (fictional data and tracked bib files only)**
- `tests/stress-cv.typ`: three pages, with:
  - long position titles wrapping beside the date rail
  - ASCII-hyphen date ranges
  - awards with ranges
  - `+ @key` publications with a hidden bibliography
  - skills, and many short teaching entries
  - it also has a variant compiled with `--input paper=us-letter`
- `tests/two-column.typ`: `columns: 2`, with several awards and entries in the narrow column.
- `tests/single-page.typ`: a one-page CV, to check C4.
- `tests/publication-helper.typ`: `publication()` on its own.

**Repository and CI changes**
- Add `.build/` to .gitignore, and `/tests/` and `/scripts/` to the typst.toml `exclude`.
- The CI validate step keeps the version check and replaces the individual compile lines with `bash scripts/check.sh --ci`.

## Tasks

| ID | Owner | Strategy | Status |
| --- | --- | --- | --- |
| cv-t0-harness | antigravity | single | accepted |
| cv-t1-polish | antigravity | single | accepted |
| cv-t2-release-docs | antigravity | single | accepted |

Spec coverage:

| Task | Spec |
| --- | --- |
| t0 | S7 |
| t1 | S1–S5, code and tests |
| t2 | S6, all documentation |

Tasks run in order. Each one starts from the previous task's commit.

## Acceptance criteria

- A1 `bash scripts/check.sh` passes with zero warnings, and `bash scripts/check.sh --ci` passes.
- A2 `bash scripts/check.sh --diff main` changes only the pages the task intends to change. The record lists them, with before/after PNGs under `.build/screens/<task>/`.
- A3 Every 2.1.x document, including `legacy/`, still compiles. With default settings, the first-page masthead is pixel-identical to `main`.
- A4 Every spec item of the task is met and visible in the screenshots. C1–C8 are resolved by the end of t2.
- A5 Diff hygiene:
  - only allowed paths change
  - no duplicated rules, dead code or commented-out code
  - no new dependencies
- A6 Each task makes one commit on `optimize/2026-11`, with the trailers `Agent: antigravity` and `Task: <id>`.

## Handoff log

Record the task, run ID, record path and accept or reject decision.
When accepting, add `- Accepted commit: <full git commit hash>` on its own line.

- 2026-11-29 planned: cv-t0-harness → cv-t1-polish → cv-t2-release-docs, queued for Antigravity (single, each task `--after` the previous one, base a fresh branch commit). Records: docs/agents/records/<task>-antigravity.md. Accept gate pending.

### Acceptance on 2026-11-29

- cv-t0-harness accepted with the follow-up corrections below. Run `cf8f772660b64f6ca4cfcf56486c89f2`, [agent record](records/cv-t0-harness-antigravity.md).
- Accepted commit: ce76d3c3e8933859b68e3e7ecd5e9ece177d5ec4
- cv-t1-polish accepted with the follow-up corrections below. Run `94dc1d7501524a3ba53cb77c7ad15913`, [agent record](records/cv-t1-polish-antigravity.md).
- Accepted commit: 17c5d47ccf0e16c663693f0c23885dba32e0b21e
- cv-t2-release-docs accepted with the follow-up corrections below. Run `67646c7b9a974a1d998e2cba349bb999`, [agent record](records/cv-t2-release-docs-antigravity.md).
- Accepted commit: 539d5dd4dfbebb852145ef847180dfe56e6c19cd
- Review corrections accepted after five failing reproductions passed against the updated entry helpers.
- Accepted commit: 3c266e546fe260cb8a7a5f8e645201746b18132c

| Specification | Observed result |
| --- | --- |
| S1 | Date ranges normalise inside annotated strings. ISO dates, non-token matches and content values pass the preservation checks. |
| S2 | Header, bullet and short-entry assertions pass on the stress fixtures. The page-edge paragraph moves with its header. A separate 1,400-word paragraph flows across pages and its last sentence appears in the PDF. Function-created enum items render 3, 8, 7 with automatic, explicit and reversed numbering. |
| S3 | Narrow awards pass the two-line label assertions. The two-column PDF shows dates below the left labels and the wide right rail beside the titles. |
| S4 | Both one-page continuation modes omit the page count and show the long date. The A4 stress document prints 1/3 and preserves its explicit date. |
| S5 | Explicit Letter and inherited Letter both render at 612 × 792 pt. Styled names yield the complete PDF title and author. |
| S6 | All 18 README Typst snippets compile with their documented surrounding context. All seven preview images and the thumbnail match the final renders pixel for pixel. |
| S7 | Typst 0.15.1 passes 26/26 targets in strict mode and CI mode. CI also passes with system fonts disabled. |

Against main, 9 existing pages changed, 7 matched, 17 test pages were added and none were removed. The top 250 pixels of all nine changed first pages match main exactly. All legacy sources are unchanged and the legacy documents compile. The three original task commits have the required trailers. The five additional regression scenarios run in the standard harness.
