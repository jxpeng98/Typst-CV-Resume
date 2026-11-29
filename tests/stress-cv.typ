// Stress test: three-page academic CV exercising wrapping titles, ASCII-hyphen
// date ranges, awards, hidden-bibliography citations, skills, teaching entries,
// and --input paper=us-letter.
// Run: typst compile --root . tests/stress-cv.typ .build/pdf/stress-cv.pdf
#import "../modernpro-cv.typ": *

#let paper = sys.inputs.at("paper", default: "a4")
#set page(paper: paper)

#show: cv.with(
  profile: (
    name: [Dr. Nova Placeholder],
    role: [Associate Professor of Speculative Systems and Simulated Governance],
    address: [Sample City, Exampleland],
    contacts: (
      (text: [nova\@candidate.invalid], link: "mailto:nova@candidate.invalid"),
      (text: [nova.candidate.invalid], link: "https://nova.candidate.invalid"),
      (text: [Fictional ID~0000-0000], link: "https://registry.example.invalid/0000-0000"),
    ),
  ),
  options: (date: "20ZZ-01-01"),
)

#section("Research Profile")
#summary[
  Researcher in the wholly invented setting of Exampleland investigating how
  imaginary public institutions evaluate simulated decision engines. The research
  programme spans synthetic audit methods, counterfactual policy trials, and
  structured stakeholder workshops across fictional municipal agencies. Every
  person, place, institution, grant, and publication below is a placeholder.
]
#section-gap

#section("Academic Appointments")
#experience(
  title: "Associate Professor of Speculative Systems, Civic Simulation, and Algorithmic Accountability",
  institution: [Exampleland University, School of Imaginary Studies],
  location: "Sample City, Exampleland",
  date: "20XY - present",
  details: [
    - Direct the Placeholder Systems Laboratory (twelve doctoral and postdoctoral fellows) running large-scale synthetic audit protocols across fictional municipal agencies.
    - Lead the interdepartmental Seminar on Counterfactual Policy Evaluation and supervise doctoral theses on transparent scoring models.
    - Chair the Faculty Methodology Board overseeing reproducibility checklists and open synthetic benchmark releases.
  ],
)
#experience(
  title: "Senior Lecturer in Comparative Imaginary Governance and Automated Public Administration",
  institution: [Placeholder Institute, Centre for Simulated Society],
  location: "Demo Harbour, Exampleland",
  date: "Sep 2019--Jun 2021",
  details: [
    - Designed the Exampleland Municipal Audit Corpus used by fourteen fictional partner laboratories for comparative governance studies.
    - Coordinated cross-faculty workshops linking hypothetical regulatory bodies with academic methodology teams.
    - Mentored early-career fellows in experimental design, qualitative policy coding, and reproducible simulation reporting.
  ],
)
#experience(
  title: "Postdoctoral Research Fellow in Computational Institutional Analysis and Model Governance",
  institution: [Mock Polytechnic University, Department of Fictional Policy],
  location: "Testford, Exampleland",
  date: "2016-2020",
  details: [
    - Developed synthetic benchmark suites measuring explanation stability under perturbed fictional administrative records.
    - Published comparative reviews of participatory review boards in hypothetical regional health and transit agencies.
    - Co-organised the biennial Summer School on Simulated Civic Infrastructure for graduate researchers.
  ],
)
#experience(
  title: "Visiting Research Associate in Algorithmic Oversight and Fictional Regulatory Studies",
  institution: [Northern Exampleland Academy of Sciences],
  location: "Port Sample, Exampleland",
  date: "Jan 2015-Aug 2016",
  details: [
    - Conducted archival analyses of invented policy memos and staged administrative hearings across three fictional provinces.
    - Authored internal technical notes on audit trail documentation and independent review protocols.
  ],
)
#section-gap

#section("Education")
#education(
  institution: [Exampleland University],
  major: [PhD in Speculative Systems and Institutional Design],
  date: "2011-2015",
  location: "Sample City, Exampleland",
  description: [Thesis: Auditing imaginary decisions in fictional civic services. Committee: Prof. Robin Sample (chair), Prof. Taylor Demo, Prof. Jordan Mock.],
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
  title: [Consortium for Transparent Simulated Public Administration and Citizen Audit Panels],
  right: "20YY-20ZZ",
  meta: [Exampleland Fictional Research Council; Principal Investigator],
  location: [480,000 example credits],
  details: [
    - Multi-institution grant supporting four postdoctoral positions and an open repository of synthetic municipal testbeds.
    - Funds annual practitioner roundtables and open-access methodological handbooks.
  ],
)
#entry(
  title: [Comparative Benchmark Infrastructure for Hypothetical Algorithmic Impact Assessments],
  right: "2021-2024",
  meta: [Placeholder Foundation for Civic Inquiry; Co-Investigator],
  location: [215,000 example credits],
  details: [
    - Built reproducible evaluation pipelines shared across six partner departments in Exampleland.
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

#show bibliography: none
#bibliography("../bib.bib", style: "chicago-author-date")
