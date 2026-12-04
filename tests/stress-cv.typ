// Stress test: multi-page academic CV exercising wrapping titles, ASCII-hyphen
// date ranges, page-break entry pagination, awards, hidden-bibliography
// citations, skills, teaching entries, PDF metadata, and layout.paper.
// Run: typst compile --root . tests/stress-cv.typ .build/pdf/stress-cv.pdf
// Variant: typst compile --root . --input paper=us-letter tests/stress-cv.typ .build/pdf/stress-cv-us-letter.pdf
#import "../modernpro-cv.typ": *

#let paper = sys.inputs.at("paper", default: "a4")
#let mark(tag) = box(width: 0pt, height: 0pt)[#metadata(none)#label(tag)]

#show: cv.with(
  profile: (
    name: [#mark("masthead-start")Dr. Nova Placeholder],
    role: [Associate Professor of Speculative Systems and Simulated Governance],
    address: [Sample City, Exampleland],
    contacts: (
      (text: [nova\@candidate.invalid], link: "mailto:nova@candidate.invalid"),
      (text: [nova.candidate.invalid], link: "https://nova.candidate.invalid"),
      (text: [Fictional ID~0000-0000], link: "https://registry.example.invalid/0000-0000"),
    ),
  ),
  layout: (paper: paper),
  options: (date: "20ZZ-01-01"),
)

#section("Research Profile")
#summary[
  Researcher in the wholly invented setting of Exampleland investigating how
  imaginary public institutions evaluate simulated decision engines. The research
  programme spans synthetic audit methods, counterfactual policy trials, and
  structured stakeholder workshops across fictional municipal agencies, focusing on
  reproducible evaluation benchmarks and transparent oversight protocols. Every
  person, place, institution, grant, and publication below is a placeholder.
]
#section-gap

#section("Academic Appointments")
#experience(
  title: [#mark("appt1-hdr")Associate Professor of Speculative Systems, Civic Simulation, and Algorithmic Accountability],
  institution: [Exampleland University, School of Imaginary Studies],
  location: "Sample City, Exampleland",
  date: "20XY - present",
  details: [
    - #mark("appt1-b1-s")Direct the Placeholder Systems Laboratory (twelve doctoral and postdoctoral fellows) running large-scale synthetic audit protocols across fictional municipal agencies.#mark("appt1-b1-e")
    - #mark("appt1-b2-s")Lead the interdepartmental Seminar on Counterfactual Policy Evaluation and supervise doctoral theses on transparent scoring models.#mark("appt1-b2-e")
    - #mark("appt1-b3-s")Chair the Faculty Methodology Board overseeing reproducibility checklists and open synthetic benchmark releases.#mark("appt1-b3-e")
  ],
)
#experience(
  title: [#mark("appt2-hdr")Senior Lecturer in Comparative Imaginary Governance and Automated Public Administration],
  institution: [Placeholder Institute, Centre for Simulated Society],
  location: "Demo Harbour, Exampleland",
  date: "Sep 2019--Jun 2021",
  details: [
    - #mark("appt2-b1-s")Designed the Exampleland Municipal Audit Corpus used by fourteen fictional partner laboratories for comparative governance studies.#mark("appt2-b1-e")
    - #mark("appt2-b2-s")Coordinated cross-faculty workshops linking hypothetical regulatory bodies with academic methodology teams.#mark("appt2-b2-e")
    - #mark("appt2-b3-s")Mentored early-career fellows in experimental design, qualitative policy coding, and reproducible simulation reporting.#mark("appt2-b3-e")
  ],
)
#experience(
  title: [#mark("appt3-hdr")Postdoctoral Research Fellow in Computational Institutional Analysis and Model Governance],
  institution: [Mock Polytechnic University, Department of Fictional Policy],
  location: "Testford, Exampleland",
  date: "2016-2020",
  details: [
    - #mark("appt3-b1-s")Developed synthetic benchmark suites measuring explanation stability under perturbed fictional administrative records.#mark("appt3-b1-e")
    - #mark("appt3-b2-s")Published comparative reviews of participatory review boards in hypothetical regional health and transit agencies.#mark("appt3-b2-e")
    - #mark("appt3-b3-s")Co-organised the biennial Summer School on Simulated Civic Infrastructure for graduate researchers.#mark("appt3-b3-e")
  ],
)
#experience(
  title: [#mark("appt4-hdr")Visiting Research Associate in Algorithmic Oversight and Fictional Regulatory Studies],
  institution: [Northern Exampleland Academy of Sciences],
  location: "Port Sample, Exampleland",
  date: "Jan 2015-Aug 2016",
  details: [
    - #mark("appt4-b1-s")Conducted archival analyses of invented policy memos and staged administrative hearings across three fictional provinces.#mark("appt4-b1-e")
    - #mark("appt4-b2-s")Authored internal technical notes on audit trail documentation, independent review protocols, and reproducible archive governance.#mark("appt4-b2-e")
    - #mark("appt4-b3-s")Drafted open-source synthetic case studies adopted in graduate seminars across Exampleland.#mark("appt4-b3-e")
  ],
)
#experience(
  title: [#mark("short-hdr")Junior Policy Analyst in Synthetic Civic Audits],
  institution: [Sample Municipal Research Office],
  location: "Sample City, Exampleland",
  date: "2014-2015",
  details: [
    - #mark("short-b1-s")Evaluated mock service-allocation rules across three municipal pilot departments and documented edge-case scoring disparities for internal review.#mark("short-b1-e")
    - #mark("short-b2-s")Prepared concise audit briefs, reproducible indicator summaries, and public transparency tables for fictional municipal council reviews.#mark("short-b2-e")
  ],
)
#section-gap

#section("Education")
#education(
  institution: [#mark("edu1-hdr")Exampleland University],
  major: [PhD in Speculative Systems and Institutional Design],
  date: "2011-2015",
  location: "Sample City, Exampleland",
  description: [#mark("edu1-d1")Thesis: Auditing imaginary decisions in fictional civic services. Committee: Prof. Robin Sample (chair), Prof. Taylor Demo, Prof. Jordan Mock.],
)
#education(
  institution: [Placeholder Institute of Technology],
  major: [MSc in Model Studies and Comparative Governance, with fictional distinction],
  date: "2009-2011",
  location: "Demo Harbour, Exampleland",
  description: [Dissertation: Counterfactual explanation templates for simulated review panels.],
)
#education(
  institution: [Testford College of Arts and Sciences],
  major: [BA (Hons) in Quantitative Social Inquiry],
  date: "2005-2009",
  location: "Testford, Exampleland",
)
#section-gap

#section("Selected Publications")
+ @placeholder2099simulatedreview
+ @placeholder2097sampleexplanations
#section-gap

#section("Working Papers and Technical Reports")
#entry(
  title: [Standardising Counterfactual Audit Logs for Multi-Agency Simulated Review Boards],
  right: "2026-11",
  meta: [N. Placeholder, R. Sample, and K. Template, Placeholder Systems Working Paper 26-04],
  details: [
    - Proposes a minimal schema for recording model versions, review rationales, and dissent summaries.
  ],
)
#entry(
  title: [Measuring Inter-Rater Reliability in Staged Civic Explanation Workshops],
  right: "2025-2026",
  meta: [N. Placeholder and A. Example, Exampleland Policy Methods Series 19],
)
#entry(
  title: [Longitudinal Evaluation of Synthetic Procurement Scoring Models in Fictional Municipalities],
  right: "2024-2025",
  meta: [N. Placeholder, T. Demo, and M. Specimen, Simulated Governance Technical Note 11],
)
#section-gap

#section("Research Funding")
#entry(
  title: [#mark("grant1-hdr")Consortium for Transparent Simulated Public Administration and Citizen Audit Panels],
  right: "20YY-20ZZ",
  meta: [Exampleland Fictional Research Council; Principal Investigator],
  location: [480,000 example credits],
  details: [
    - #mark("grant1-b1-s")Multi-institution grant supporting four postdoctoral positions and an open repository of synthetic municipal testbeds.#mark("grant1-b1-e")
    - #mark("grant1-b2-s")Funds annual practitioner roundtables and open-access methodological handbooks.#mark("grant1-b2-e")
  ],
)
#entry(
  title: [Comparative Benchmark Infrastructure for Hypothetical Algorithmic Impact Assessments],
  right: "2021-2024",
  meta: [Placeholder Foundation for Civic Inquiry; Co-Investigator],
  location: [215,000 example credits],
  details: [
    - #mark("benchmark-first")Built reproducible evaluation pipelines shared across six partner departments in Exampleland.
    - Published a fictional casebook comparing the scoring rules used by each partner department.
    - Designed paired trials to measure the effect of a missing record on each simulated allocation.
    - Worked with sample-data stewards to document the provenance and limits of the trial records.
    - Ran workshops where independent reviewers traced each simulated decision back to its inputs.
    - Audited versioned scoring notebooks with partner analysts to confirm deterministic replay across releases.
    - Documented edge-case failure modes and fallback thresholds in a shared municipal review appendix.
    - Released an annotated archive of trial results and a teaching guide for the next cohort.#mark("benchmark-last")
  ],
)
#entry(
  title: [Seed Grant for Participatory Model Documentation in Fictional Regional Transit],
  right: "2019-2021",
  meta: [Demo Harbour Civic Innovation Fund; Lead Investigator],
  location: [64,000 example credits],
)
#section-gap

#section("Awards and Honours")
#award(
  award: "Distinguished Mid-Career Fellowship in Speculative Systems",
  institution: "Exampleland Academy of Imaginary Sciences",
  date: "2023-2025",
)
#award(
  award: "Best Paper Prize, Annual Fictional Systems Symposium",
  institution: "Placeholder Scholarly Society",
  date: "2022",
)
#award(
  award: "Early Career Fictional Teaching Excellence Medal",
  institution: "Exampleland University",
  date: "2020-2021",
)
#award(
  award: "Placeholder Doctoral Research Fellowship",
  institution: "Placeholder Institute",
  date: "2011-2015",
)
#award(
  award: "Dean's Commendation for Graduate Methodological Innovation",
  institution: "Placeholder Institute of Technology",
  date: "2010-2011",
)
#section-gap

#section("Teaching")
#entry(
  title: [SPEC 410: Speculative Research Methods and Audit Design],
  right: "2022-present",
  meta: [Exampleland University · Graduate core seminar (45 students)],
)
#entry(
  title: [SPEC 320: Counterfactual Reasoning in Fictional Public Policy],
  right: "2021-present",
  meta: [Exampleland University · Senior undergraduate lecture (80 students)],
)
#entry(
  title: [SPEC 215: Introduction to Simulated Civic Infrastructure],
  right: "2020-2024",
  meta: [Exampleland University · Undergraduate lecture and lab (110 students)],
)
#entry(
  title: [GOV 502: Participatory Evaluation of Imaginary Decision Systems],
  right: "2019-2021",
  meta: [Placeholder Institute · Master's capstone workshop (30 students)],
)
#entry(
  title: [GOV 408: Qualitative Coding for Administrative Audit Studies],
  right: "2019-2021",
  meta: [Placeholder Institute · Graduate methods module (28 students)],
)
#entry(
  title: [POL 312: Algorithmic Oversight and Fictional Regulatory Regimes],
  right: "2017-2020",
  meta: [Mock Polytechnic University · Upper-division seminar (35 students)],
)
#entry(
  title: [POL 204: Quantitative Evidence in Municipal Decision-Making],
  right: "2016-2019",
  meta: [Mock Polytechnic University · Undergraduate lecture (95 students)],
)
#entry(
  title: [SUM 101: Intensive Workshop on Reproducible Synthetic Benchmarks],
  right: "2018-2023",
  meta: [Exampleland Summer School · Annual short course (40 participants)],
)
#entry(
  title: [METH 105: Foundations of Experimental Policy Design],
  right: "2015-2016",
  meta: [Northern Exampleland Academy · Teaching Fellow (60 students)],
)
#entry(
  title: [METH 102: Statistical Literacy for Public Administration],
  right: "2013-2015",
  meta: [Exampleland University · Graduate Teaching Assistant (75 students)],
)
#section-gap

#section("Skills and Methods")
#skill-line(
  title: "Quantitative Methods",
  content: [Synthetic audit protocols, counterfactual trial design, multilevel regression, sensitivity analysis, inter-rater reliability.],
)
#skill-line(
  title: "Qualitative Methods",
  content: [Staged stakeholder workshops, structured policy interviews, archival document coding, participatory governance reviews.],
)
#skill-line(
  title: "Computational Tools",
  content: [Tool Alpha, Tool Beta, Tool Gamma, Tool Delta, reproducible workflow scripting, Typst technical publishing.],
)
#skill-line(
  title: "Languages",
  content: [Examplelish (native), Mockish (fluent), Samplean (reading proficiency).],
)
#section-gap

#section("Academic Service")
#detail-line(
  title: "Editorial",
  content: [Associate Editor, Journal of Imaginary Systems (2022-present); Editorial Board, Simulated Governance Review (2020-present).],
)
#detail-line(
  title: "Committees",
  content: [Programme Co-Chair, Fictional Systems Symposium (2024-2025); Panel Member, Exampleland Fictional Research Council (2021-present).],
)
#section-gap

#section("References")
#reference-list(references: (
  (
    name: "Professor Robin Sample",
    position: "Chair in Imaginary Systems",
    department: "School of Placeholder Studies",
    institution: "Exampleland University",
    address: "Sample City, Exampleland",
    email: "robin.sample@referee.invalid",
  ),
  (
    name: "Professor Taylor Demo",
    position: "Director, Simulated Policy Institute",
    department: "Department of Fictional Policy",
    institution: "Placeholder Institute",
    address: "Demo Harbour, Exampleland",
    email: "taylor.demo@referee.invalid",
  ),
))

#context {
  // Paper size and top-left masthead geometry (S5 / shared contract).
  if paper == "us-letter" {
    assert(calc.abs(page.width - 8.5in) < 0.1pt, message: "us-letter width mismatch")
    assert(calc.abs(page.height - 11in) < 0.1pt, message: "us-letter height mismatch")
  } else {
    assert(calc.abs(page.width - 210mm) < 0.1pt, message: "a4 width mismatch")
    assert(calc.abs(page.height - 297mm) < 0.1pt, message: "a4 height mismatch")
  }
  let masthead = query(<masthead-start>).first().location().position()
  assert.eq(masthead.page, 1)
  assert(calc.abs(masthead.x - 2.2cm) < 0.1pt, message: "masthead left margin drifted")
  assert(masthead.y >= 2cm - 0.1pt and masthead.y <= 2cm + 18pt, message: "masthead top position drifted")

  // PDF metadata (S5).
  assert.eq(document.title.text, "Dr. Nova Placeholder — Curriculum vitae")
  assert.eq(document.author, ("Dr. Nova Placeholder",))

  // Entry header stays with its first detail line (S2).
  for (hdr, detail) in (
    (<appt1-hdr>, <appt1-b1-s>),
    (<appt2-hdr>, <appt2-b1-s>),
    (<appt3-hdr>, <appt3-b1-s>),
    (<appt4-hdr>, <appt4-b1-s>),
    (<short-hdr>, <short-b1-s>),
    (<edu1-hdr>, <edu1-d1>),
    (<grant1-hdr>, <grant1-b1-s>),
  ) {
    assert.eq(
      query(hdr).first().location().page(),
      query(detail).first().location().page(),
      message: "entry header stranded from first detail line",
    )
  }

  // No single bullet splits across a page break (S2).
  for (b-start, b-end) in (
    (<appt1-b1-s>, <appt1-b1-e>),
    (<appt1-b2-s>, <appt1-b2-e>),
    (<appt1-b3-s>, <appt1-b3-e>),
    (<appt2-b1-s>, <appt2-b1-e>),
    (<appt2-b2-s>, <appt2-b2-e>),
    (<appt2-b3-s>, <appt2-b3-e>),
    (<appt3-b1-s>, <appt3-b1-e>),
    (<appt3-b2-s>, <appt3-b2-e>),
    (<appt3-b3-s>, <appt3-b3-e>),
    (<appt4-b1-s>, <appt4-b1-e>),
    (<appt4-b2-s>, <appt4-b2-e>),
    (<appt4-b3-s>, <appt4-b3-e>),
    (<short-b1-s>, <short-b1-e>),
    (<short-b2-s>, <short-b2-e>),
    (<grant1-b1-s>, <grant1-b1-e>),
    (<grant1-b2-s>, <grant1-b2-e>),
  ) {
    assert.eq(
      query(b-start).first().location().page(),
      query(b-end).first().location().page(),
      message: "single bullet split across page break",
    )
  }

  assert(query(<benchmark-first>).first().location().page() < query(<benchmark-last>).first().location().page(),
    message: "the benchmark grant should span a page boundary between bullets")
  assert(query(<appt4-b3-e>).first().location().page() < query(<short-hdr>).first().location().page(),
    message: "the short appointment should move to the next page")

  // Short entry (~5 lines) at the page 1->2 boundary moves whole (S2).
  assert.eq(
    query(<short-hdr>).first().location().page(),
    query(<short-b2-e>).first().location().page(),
    message: "short entry split across page break",
  )

  // Date-range normalisation contract (S1).
  assert.eq(_normalize-date("2016-2020"), "2016–2020")
  assert.eq(_normalize-date("20XY - present"), "20XY–present")
  assert.eq(_normalize-date("Sep 2019--Jun 2021"), "Sep 2019–Jun 2021")
  assert.eq(_normalize-date("2026-11"), "2026-11")
  assert.eq(_normalize-date("20ZZ-01-01"), "20ZZ-01-01")
  assert.eq(_normalize-date([2016-2020]), [2016-2020])
}

#show bibliography: none
#bibliography("../bib.bib", style: "chicago-author-date")
