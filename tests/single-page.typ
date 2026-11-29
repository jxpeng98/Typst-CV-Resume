// Single-page CV test verifying footer behaviour on a one-page document.
// Run: typst compile --root . tests/single-page.typ .build/pdf/single-page.pdf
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
  options: (
    last-updated: true,
    page-count: true,
    date: "20ZZ-01-01",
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
