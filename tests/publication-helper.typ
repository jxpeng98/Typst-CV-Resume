// Standalone test for the publication() helper using the tracked repo bib.bib.
// Run: typst compile --root . tests/publication-helper.typ .build/pdf/publication-helper.pdf
#import "../modernpro-cv.typ": *

#show: cv.with(
  profile: (
    name: [Dr. Nova Placeholder],
    role: [Lecturer in Speculative Systems],
    address: [Sample City, Exampleland],
    contacts: (
      (text: [nova\@candidate.invalid], link: "mailto:nova@candidate.invalid"),
      (text: [nova.candidate.invalid], link: "https://nova.candidate.invalid"),
    ),
  ),
  options: (date: "20ZZ-01-01"),
)

#section("Publications")
#publication(path("../bib.bib"), "chicago-author-date")
