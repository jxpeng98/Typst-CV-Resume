// Two-column layout test verifying narrow-column award and entry date stacking
// while keeping wide right-column date rails unchanged.
// Run: typst compile --root . tests/two-column.typ .build/pdf/two-column.pdf
#import "../modernpro-cv.typ": *

#let mark(tag) = box(width: 0pt, height: 0pt)[#metadata(none)#label(tag)]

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
      award: [#mark("a1-s")Early Career Fictional Prize],
      institution: [Exampleland University#mark("a1-e")],
      date: [#mark("a1-date")20YY],
    )
    #award(
      award: [#mark("a2-s")Placeholder Doctoral Fellowship],
      institution: [Placeholder Institute#mark("a2-e")],
      date: "20XS-20XW",
    )
    #award(
      award: [#mark("a3-s")Symposium Best Paper Prize],
      institution: [Placeholder Society#mark("a3-e")],
      date: "Sep 2019--Jun 2021",
    )
    #award(
      award: [#mark("a4-s")Visiting Scholar Stipend],
      institution: [Mock Polytechnic#mark("a4-e")],
      date: "2018-2019",
    )
    #section-gap

    #section("Education")
    #education(
      institution: [#mark("edu-l-s")Exampleland University],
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
      title: [Fictional Systems Symposium Committee],
      right: "20XY - present",
      meta: [Area Coordinator],
    )
    #entry(
      title: [Exampleland Research Council Panel],
      right: "2022-2025",
      meta: [External Assessor],
    )
  ],
  right: [
    #section("Academic Appointments")
    #experience(
      title: [#mark("r1-title")Lecturer in Speculative Systems],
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
      title: [#mark("detail-start")Qualitative],
      content: [staged workshops, fictional interviews, sample-policy analysis#mark("detail-end")],
    )
    #detail-line(
      title: [#mark("detail-next")Tools],
      content: [Tool Alpha, Tool Beta, Tool Gamma, Tool Delta],
    )
    #context {
      // Narrow-column awards wrap to at most two lines with the date stacked beneath.
      let line-step = measure(text(default-cv-style.body-size)[Ag]).height + default-cv-style.body-leading.to-absolute()
      for (s, e) in ((<a1-s>, <a1-e>), (<a2-s>, <a2-e>), (<a3-s>, <a3-e>), (<a4-s>, <a4-e>)) {
        let start = query(s).first().location().position()
        let end = query(e).first().location().position()
        assert.eq(start.page, 1)
        assert.eq(end.page, 1)
        assert(
          end.y - start.y <= line-step + 2pt,
          message: "narrow-column award wrapped beyond two lines",
        )
      }
      let y(tag) = query(tag).first().location().position().y
      let wrapped-pitch = y(<detail-end>) - y(<detail-start>)
      assert(wrapped-pitch > 0pt and y(<detail-next>) - y(<detail-end>) > wrapped-pitch)
      let date-height = measure(text(default-cv-style.small-size)[20YY]).height
      let label-height = measure(text(default-cv-style.body-size)[Placeholder]).height
      let label-to-date = y(<a1-date>) - date-height - y(<a1-e>)
      let date-to-next = y(<a2-s>) - label-height - y(<a1-date>)
      assert(label-to-date >= (0.3em).to-absolute())
      assert(date-to-next >= 1.5 * label-to-date)
      // Single page and clean PDF metadata.
      assert.eq(counter(page).final().first(), 1)
      assert.eq(document.title.text, "Dr. Nova Placeholder — Curriculum vitae")
    }
  ],
)
