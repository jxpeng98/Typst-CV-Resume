## Summary

Passed on Typst 0.15.1 against 76dbd5b. Codex executed this handoff locally. The commit retains the relay trailer specified in PLAN.md A6.

## Changes

The default rhythm now uses 2em above sections, 1.45em between entries, 0.62em body leading and 0.86em list spacing. Relaxed sections use 2.4em. Detail lines use separate blocks and narrow entry and award dates have a 0.6em gap. The README includes the four-key restore recipe. The seven previews and the thumbnail were rendered from the canonical examples.

## Verification

- Strict, CI, and PDF plus PNG runs each passed all 26 targets. The reference comparison also compiled all 26 at 76dbd5b. Both legacy CVs and the legacy cover letter compiled.
- The reference comparison found 24 changed pages, 9 identical pages and one added page. The changed groups were example_single, example_double, the five photo variants, both starters, both long-contact overflow variants, publication-helper, both single-page variants and two-column (all page 1), entry-regression-enum page 1, entry-regression-paragraph page 2, stress-cv pages 1–3 and stress-cv-us-letter pages 1–4. The additional page is stress-cv page 4.
- Only A4 stress-cv changed page count, from three to four. US Letter kept four pages. At both paper sizes the short appointment moves whole to page 2. The benchmark grant begins on page 2 and continues on page 3. Five additional fictional bullets make the latter case observable. The original bullet and header assertions still run.
- The top 250 rows at 150 ppi matched exactly in the seven examples and both starters. In the wrapping stress header the second role line moved 0.73pt. Each extra contact line in the inline and rail overflow tests added 0.62pt of displacement.
- The example on relaxed settings has two pages, up from one in the separate baseline render. Its References heading and both referees move together. The default example stays on one page.
- The restore recipe compiled against example_single. The raster matched the baseline through row 1206, covering the section, entry, paragraph and list spacing before the detail lines. The second detail line and subsequent content moved down 2.3pt with the new block separation.

### Geometry

Visible gaps were measured in the 150 ppi example renders. One raster row is 0.48pt. Ink shapes affect the clearance between individual words and entries.

| Measurement | Observed |
| --- | --- |
| Previous content to heading | 17.8pt before Academic Appointments in the single example, 18.2pt before Education in the double example |
| Heading to its first entry | 7.7–8.2pt at those sections |
| First appointment to second appointment, double example | 13.9pt, previously 11.5pt |
| Body baseline pitch | 13.2pt, previously 12.5pt |
| Methods detail lines, double example | 5.8pt, previously 2.9pt |
| First narrow award label to date, double example | 3.8pt, previously 1.4pt |
| Clear space above footer | Single 71.5pt, flat-photo 94.1pt, double 174.7pt |

## Screenshots

The before and after sets in `.build/screens/cv-t3-rhythm/` include both examples, two-column, both stress paper sizes, the relaxed copy and the thumbnail. The directory also contains the restore render, geometry log and visual review sheet. All seven tracked previews are 1240 × 1754. The thumbnail is 1844 × 2608.

## Decisions needed

None.
