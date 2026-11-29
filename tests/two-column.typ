// Two-column layout test exercising awards and entries in the narrow left column.
// Run: typst compile --root . tests/two-column.typ .build/pdf/two-column.pdf
#import "../modernpro-cv.typ": *

#show: cv.with(
  columns: 2,
  profile: (
    name: [Dr. Nova Placeholder],
    role: [Lecturer in Speculative Systems],
    address: [Sample City, Exampleland],
    contacts: (
      (text: [nova\@candidate.invalid], link: "mailto:nova@candidate.invalid"),
      (text: [nova.candidate.invalid], link: "https://nova.candidate.invalid"),
      (text: [Fictional ID~0000-0000], link: "https://registry.example.invalid/0000-0000"),
    ),
  ),
  options: (date: "20ZZ-01-01"),
  left: [
    #section("Research Focus")
    #summary[
      Simulated accountability, imaginary governance, and the evaluation of
      hypothetical decision engines in Exampleland.
    ]
    #section-gap

    #section("Awards")
    #award(
      award: "Early Career Fictional Governance Prize",
      institution: "Exampleland University",
      date: "20YY",
    )
    #award(
      award: "Placeholder Doctoral Research Fellowship",
      institution: "Placeholder Institute",
      date: "20XS-20XW",
    )
    #award(
      award: "Symposium Best Paper Commendation",
      institution: "Placeholder Scholarly Society",
      date: "Sep 2019--Jun 2021",
    )
    #award(
      award: "Visiting Scholar Travel Stipend",
      institution: "Mock Polytechnic University",
      date: "2018-2019",
    )
    #section-gap

    #section("Education")
    #education(
      institution: [Exampleland University],
      major: [PhD in Speculative Systems],
      date: "20XS-20XW",
      location: "Sample City",
    )
    #education(
      institution: [Placeholder Institute of Technology],
      major: [MSc in Model Studies],
      date: "20XQ-20XR",
      location: "Demo Harbour",
    )
    #section-gap

    #section("Selected Service")
    #entry(
      title: [Fictional Systems Symposium Programme Committee],
      right: "20XY - present",
      meta: [Area Coordinator],
    )
    #entry(
      title: [Exampleland Research Council Review Panel],
      right: "2022-2025",
      meta: [External Assessor],
    )
  ],
  right: [
    #section("Academic Appointments")
    #experience(
      title: "Lecturer in Speculative Systems",
      institution: [Exampleland University, School of Imaginary Studies],
      location: "Sample City, Exampleland",
      date: "20XY-present",
      details: [
        - Lead the Placeholder Systems Lab and supervise entirely simulated studies across fictional municipal agencies.
        - Convene graduate seminars on counterfactual evaluation and transparent audit workflows.
      ],
    )
    #experience(
      title: "Research Fellow in Imaginary Governance",
      institution: [Placeholder Institute, Centre for Simulated Society],
      location: "Demo Harbour, Exampleland",
      date: "20XW-20XY",
      details: [
        - Built open synthetic benchmarks for testing administrative scoring pipelines.
      ],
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

    #section("Research Funding")
    #entry(
      title: [Imaginary Civic Systems],
      right: "20YY-20ZZ",
      meta: [Exampleland Fictional Research Council; Lead Investigator],
      location: [318,000 example credits],
    )
    #entry(
      title: [Simulated Policy Audit Benchmarks],
      right: "2020-2023",
      meta: [Placeholder Foundation; Co-Investigator],
      location: [145,000 example credits],
    )
    #section-gap

    #section("Methods and Tools")
    #detail-line(
      title: "Quantitative",
      content: [synthetic trials, mock audits, generated surveys],
    )
    #detail-line(
      title: "Qualitative",
      content: [staged workshops, fictional interviews, sample-policy analysis],
    )
    #detail-line(
      title: "Tools",
      content: [Tool Alpha, Tool Beta, Tool Gamma, Tool Delta],
    )
  ],
)
