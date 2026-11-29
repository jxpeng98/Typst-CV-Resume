// Single-page CV test verifying footer behaviour (no "1 / 1" counter, default
// long date format, and PDF metadata) in both continuation-header modes.
// Run: typst compile --root . tests/single-page.typ .build/pdf/single-page.pdf
// Variant: typst compile --root . --input continue-header=false tests/single-page.typ .build/pdf/single-page-no-continue.pdf
#import "../modernpro-cv.typ": *

#let continue-header = sys.inputs.at("continue-header", default: "true") == "true"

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
  layout: (continue-header: continue-header),
  options: (
    last-updated: true,
    page-count: true,
  ),
)

#section("Research Profile")
#summary[
  Researcher in Exampleland examining how imaginary institutions audit
  simulated decision engines using synthetic trials and counterfactual studies.
]
#section-gap

#section("Academic Appointments")
#experience(
  title: "Lecturer in Speculative Systems",
  institution: [Exampleland University, School of Imaginary Studies],
  location: "Sample City, Exampleland",
  date: "20XY-present",
  details: [
    - Lead the Placeholder Systems Lab and teach speculative research methods.
  ],
)
#experience(
  title: "Research Fellow in Imaginary Governance",
  institution: [Placeholder Institute],
  location: "Demo Harbour, Exampleland",
  date: "20XW-20XY",
)
#section-gap

#section("Education")
#education(
  institution: [Exampleland University],
  major: [PhD in Speculative Systems],
  date: "20XS-20XW",
  location: "Sample City, Exampleland",
  description: [Thesis: Auditing imaginary decisions in fictional civic services.],
)
#section-gap

#section("Selected Publications")
#entry(
  title: [Governing imaginary models through simulated review],
  right: "20YY",
  meta: [N. Placeholder and A. Example, Journal of Imaginary Systems 8(2)],
)
#entry(
  title: [When sample explanations change fictional decisions],
  right: "20YX",
  meta: [N. Placeholder, R. Sample, and T. Demo, Simulated Governance Review 12(4)],
)
#section-gap

#section("Skills")
#skill-line(
  title: "Methods",
  content: [Synthetic audits, counterfactual trials, staged workshops.],
)
#skill-line(
  title: "Tools",
  content: [Tool Alpha, Tool Beta, Tool Gamma.],
)

#context {
  assert.eq(counter(page).final().first(), 1, message: "single-page test must fit on one page")
  assert.eq(document.title.text, "Dr. Nova Placeholder — Curriculum vitae")
  assert.eq(document.author, ("Dr. Nova Placeholder",))
}
