# Project plan: modernpro-cv 2.2.0

## Goal

Polish the details and usability of modernpro-cv without changing its design language, and keep it the visual twin of modernpro-coverletter.

Work happens on the local branch `optimize/2026-11` (base `main` @ e59cd87). Typst 0.15.1 is the reference compiler. Agents never push, tag or publish.

Round 2 (2026-12-02): a style review found the vertical rhythm too flat. §S8 rebalances the spacing (findings C9–C11, task cv-t3-rhythm), and the result folds into the unreleased 2.2.0.

Round 3 (2026-12-02): a review of the round-2 renders found two side effects. §S9 regroups awards, lets narrow-column dates follow the preset and returns the relaxed section gap to 2em (findings C12–C13, task cv-t4-rhythm-fixes). The result also folds into 2.2.0.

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
| C9 | Flat vertical rhythm: the visible space above a section heading (11–12.5pt) barely exceeds the space between entries (9.6–11.5pt), so a heading sits almost as close to the previous section as to its own first entry | `default-cv-style` 41-50, `cv-rhythm` 57-95 (76dbd5b) |
| C10 | Body text runs about 100 characters per line at a 12.5pt line pitch (1.25×), so long descriptions read grey | `default-cv-style.body-leading` 49 (76dbd5b) |
| C11 | Consecutive `detail-line`s form one paragraph joined by forced line breaks, so items sit 2.9–3.4pt apart, no further than a wrapped line. In narrow columns an `award` or entry date sits about 1pt below its label | `oneline-title-item` 468-481, narrow-date `v(0.32em)` at 307 and 536 (76dbd5b) |
| C12 | Since round 2, a narrow award's wrapped label line, its date and the next award sit 4.3pt, 3.8–5.8pt and 6.2–6.7pt apart, so an awards list reads as one column of lines (tests/two-column, example_double). In wide layouts the next award starts 4.8–6.2pt below a label that wraps at 4.3–5.8pt (stress-cv A4 page 3). In compact the fixed 0.6em date gap is twice the 0.3em row gap, so a narrow date drifts toward the next award or the qualifier line | `award` 520-558 (date `v(0.6em)` 538, trailing `v(style.entry-row-gap, weak: true)` 556), `_entry-header` narrow date `v(0.6em)` 307 (adab59b) |
| C13 | With `preset: "relaxed"`, the 2.4em section gap pushes example_single onto a second page that holds only References. At 2em it fits on one page with 30.7pt above the footer; at 2.2em only 18.7pt remain | `cv-rhythm` relaxed `section-gap` 72 (adab59b) |

## Decisions

- D1 Keep the current design: tokens, masthead, header modes, rhythm presets, photo styles. No new themes.
- D2 Follow the shared contract below. It is identical in the modernpro-coverletter plan.
- D3 The API stays non-breaking. The 2.1.x flat and grouped APIs keep working, and explicit user values beat new defaults. The release is version 2.2.0.
- D4 `legacy/` stays untouched and must keep compiling.
- D5 No new package dependencies. fontawesome 0.6.2 stays. There is no network, so do not upgrade packages.
- D6 `update.py` may be run but not edited. Do not touch `release.sh`, `publishUpdate.sh`, `localUpdate.sh` or `my.secrets`.
- D7 All sample content stays fictional.
- D8 Round 2 supersedes D1 for vertical rhythm only. The default and relaxed presets change as §S8 specifies. The compact preset, every other token, the masthead, header modes and photo styles stay.
- D9 Round 2 folds into the unreleased 2.2.0 (no tag exists). Do not change the version; amend the 2.2.0 CHANGELOG entry.
- D10 Round 2 adds no option, token or layout key. The README documents how to restore the 2.1 density with the existing per-key `layout` overrides.
- D11 Round 3 corrects two side effects of round 2 (C12–C13). D9 and D10 apply: it folds into 2.2.0 and adds no option, token or layout key. The new gaps are expressions of existing tokens.
- D12 Awards separate like list items, and narrow-column dates follow the preset, as §S9 specifies.
- D13 The relaxed `section-gap` becomes 2em, equal to default. This replaces the §S8 value.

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

### S8 Vertical rhythm (C9–C11, round 2)

**Preset values**

| Key | default: now → new | relaxed: now → new |
| --- | --- | --- |
| `section-gap` | 1.3em → 2em | 1.6em → 2.4em |
| `item-gap` | 1.2em → 1.45em | 1.5em, unchanged |
| `body-leading` | 0.55em → 0.62em | 0.68em, unchanged |
| `list-spacing` | 0.78em → 0.86em | 0.95em, unchanged |

- Every other key and the whole compact preset stay. Relaxed stays at least as open as default on every key.

**Detail lines**
- Each `detail-line` (`oneline-title-item`) call renders as its own block, with no space above and `list-spacing` below. Consecutive lines then separate like list items, a wrapped line keeps the body leading, and the gap under a section heading does not change. The signature stays.

**Narrow-column dates**
- Below `_narrow-column-width`, the gap between a label or title and its date line grows from 0.32em to 0.6em, in both `_entry-header` and `award`. Wide layouts change only through the preset values.

**Expected result**

A prototype with exactly the default, detail-line and narrow-date changes produced these values on 2026-12-02 (visible whitespace at 150 ppi, in example_single and example_double):

| Gap | Now | Target (±1pt) |
| --- | --- | --- |
| content → section heading | 11–12.5pt | 17.8–19.2pt |
| section heading → first entry | 7.7–8.6pt | unchanged |
| entry → entry | 9.6–11.5pt | ≈13.9pt |
| body line pitch | 12.5pt | ≈13.2pt |
| detail line → detail line (two-column) | 2.9–3.4pt | ≈6.2pt |
| narrow award label → date | ≈1pt | ≈4.3pt |

- Page counts: all 26 harness targets keep their page count, except stress-cv on A4, which grows from 3 to 4 pages. One-page documents keep at least 70pt free above the footer (example_single 72pt, example_photo_styles 95pt, example_double 176pt).
- Masthead: the top 250px at 150 ppi stays pixel-identical for every example and starter. Wrapped masthead lines (the stress-cv role line, the header-overflow inline and rail contacts) follow the body leading as before and move by less than 1pt per wrapped line. Accept this; do not add a masthead leading token.

**Tests**
- tests/two-column.typ asserts that consecutive detail lines sit further apart than the wrapped-line pitch, and that a narrow award's date starts at least 0.5em below its label.
- tests/stress-cv.typ: replace "three-page" in the header comment with an accurate description. The A4 and US Letter renders must still exercise the pagination rules: a long entry breaking between bullets, and the short entry moving whole. If the new rhythm stops producing either case, adjust the fictional content, never the assertions.

**Documentation**
- README:
  - Common recipes: a "Restore the 2.1 spacing" recipe with `layout: (section-gap: 1.3em, item-gap: 1.2em, body-leading: 0.55em, list-spacing: 0.78em)`
  - Troubleshooting: a CV that runs longer after upgrading points to that recipe or to `preset: "compact"`
  - check the preset descriptions in "The four settings"
- CHANGELOG: a "### Changed" subsection in the 2.2.0 entry with the new values, the detail-line separation, the narrow-date gap and the restore recipe.
- Regenerate the seven screenshots and thumbnail.png as §S6 specifies. The thumbnail comes from example_single page 1 at 1844×2608.

### S9 Award grouping, narrow dates and relaxed sections (C12–C13, round 3)

**Values**

The new gaps reuse existing tokens.

| Gap | adab59b | New |
| --- | --- | --- |
| after each `award`, at every width | `entry-row-gap` | `list-spacing` |
| narrow `award`: label → date | 0.6em | `body-leading * 0.75` |
| narrow `_entry-header`: title → date | 0.6em | `entry-row-gap` |
| relaxed `section-gap` | 2.4em | 2em |

| Resolved | compact | default | relaxed |
| --- | --- | --- | --- |
| after each award | 0.48em | 0.86em | 0.95em |
| narrow award label → date | 0.315em | 0.465em | 0.51em |
| narrow entry title → date | 0.3em | 0.7em | 0.88em |

- An award is a list item, so consecutive awards separate like bullets and detail lines. A narrow award's date belongs to its label and sits closer than a wrapped line. A narrow entry's date is one more row of the entry and takes the entry's row gap.
- The relaxed `section-gap` replaces the §S8 value, and relaxed stays at least as open as default on every key. The rest of §S8 stays.

**Expected result**

A prototype with exactly these four changes produced these values on 2026-12-02 (visible whitespace at 150 ppi, default preset unless noted):

| Gap | adab59b | Target (±1pt) |
| --- | --- | --- |
| narrow award label → date (two-column, example_double) | 3.8–5.8pt | 2.9–4.3pt |
| narrow award date → next award | 6.2–6.7pt | 7.7–8.6pt |
| wide award → next award (stress-cv A4 page 3) | 4.8–6.2pt | 6.2–8.2pt |
| wide award, wrapped label line | 4.3–5.8pt | unchanged |
| narrow entry title → date (two-column Education) | 3.8pt | ≈5.3pt |
| narrow entry date → qualifier | 6.7pt | unchanged |
| relaxed narrow entry title → date | 3.8pt | ≈6.7pt |
| relaxed content → section heading | 21.6–24pt | 17.8–19.7pt |

- Compact, checked in a copy: a narrow award's date sits closer to its own label than to the next award, and a narrow entry's title, date and qualifier rows are evenly spaced, as in 76dbd5b.
- Pages: against adab59b only example_double p1, two-column p1, template-cv-double p1, stress-cv p3–p4 and stress-cv-us-letter p3 change. Page counts and the free space of one-page documents stay, and the top 250px of every first page stays pixel-identical. In the A4 stress fixture, Academic Service now moves whole to page 4.
- Relaxed, checked in copies: example_single fits on one page with at least 25pt above the footer (prototype 30.7pt), and example_double stays on one page.

**Tests**
- tests/two-column.typ: replace the assertion that a narrow award's date starts at least 0.5em below its label. For the first award, assert instead that the date starts at least 0.3em below the label, and that the space from the date to the next award is at least 1.5 times the space from the label to the date. Keep the detail-line assertion.
- Add no harness target; `scripts/**` stays forbidden. Check compact and relaxed through untracked copies under `.build/`.

**Documentation**
- README:
  - "The four settings": replace "with the widest gaps between sections" with an accurate description. Relaxed shares the default section gap and opens entries, rows, lines and lists further.
  - "Restore the 2.1 spacing": the note under the recipe also says that awards and narrow-column dates keep the 2.2 layout.
- CHANGELOG, 2.2.0 "### Changed":
  - relaxed sections use the same 2em gap as default
  - awards are separated by list spacing
  - a narrow award date sits three quarters of the body leading below its label, and a narrow entry date takes the entry row gap
  - remove the blank line that splits the list
- Regenerate screenshots/cv-double.png. The other six previews and thumbnail.png stay unchanged and must still match fresh renders.

## Tasks

| ID | Owner | Strategy | Status |
| --- | --- | --- | --- |
| cv-t0-harness | antigravity | single | accepted |
| cv-t1-polish | antigravity | single | accepted |
| cv-t2-release-docs | antigravity | single | accepted |
| cv-t3-rhythm | antigravity | single | accepted |
| cv-t4-rhythm-fixes | antigravity | single | accepted |

Spec coverage:

| Task | Spec |
| --- | --- |
| t0 | S7 |
| t1 | S1–S5, code and tests |
| t2 | S6, all documentation |
| t3 | S8: code, tests and documentation (round 2, render baseline 76dbd5b) |
| t4 | S9: code, tests and documentation (round 3, render baseline adab59b) |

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
- A7 Round 2 (cv-t3-rhythm): A2 and A3 compare against 76dbd5b instead of `main`, and the A3 masthead check applies as §S8 states. The measured gaps, page counts and free space match §S8.
- A8 Round 3 (cv-t4-rhythm-fixes): A2 and A3 compare against adab59b. Only the pages §S9 lists change, and the measured values match §S9, including the compact and relaxed checks. A6 applies; an agent other than Antigravity adds an `Executed-by:` trailer, as in round 2.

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

### Round 2 (2026-12-02)

- Accepted `cv-t3-rhythm` on 2026-12-02. Codex completed the [brief](briefs/cv-t3-rhythm.md) locally. Strict and CI checks each passed all 26 targets. Against `76dbd5b`, the mastheads of all seven examples and both starters matched pixel for pixel in the top 250 rows. Only the A4 stress fixture gained a page. See the [acceptance record](records/cv-t3-rhythm-antigravity.md) for spacing measurements and render comparisons.
- Accepted commit: adab59b85743f113f42a6e11117d97a3f6c14ea3

### Round 3 (2026-12-02)

- 2026-12-02 review of the cv-t3-rhythm renders. The §S8 measurements hold, the previews and thumbnail match fresh renders, and the restore recipe reproduces 76dbd5b up to the first detail line. Two side effects found: C12 and C13.
- 2026-12-03 accepted `cv-t4-rhythm-fixes`. Antigravity completed the [brief](briefs/cv-t4-rhythm-fixes.md) in run `f112614b346645b9951c3c440746f2a0`. Codex fixed the automatic list-spacing regression found in review and added coverage to the standard harness. All 26 targets passed strict and CI checks. The two accepted footer-clearance changes were +1.44pt for `template-cv-double` and −3.36pt for `two-column`. The [execution record](records/cv-t4-rhythm-fixes-antigravity.md) includes the measurements and final visual comparison against `adab59b`.
- Accepted commit: d347bbceb33d0efc08abc66a899b5cf51b2679d4
- Accepted commit: ada19c9bdd7dabf9a8307201a3fee16a3a551720
