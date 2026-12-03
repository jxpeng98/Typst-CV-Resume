// Run each case independently so a failure identifies the public behaviour.
#import "../modernpro-cv.typ": *

#let scenario = sys.inputs.at("case", default: "enum")
#set page("us-letter")
#show: cv.with(
  profile: (name: [#text(red)[Dr. Jane] *Doe*]),
  layout: if scenario == "enum" { (list-spacing: auto,) },
)

#if scenario == "enum" {
  context {
    assert.eq(list.spacing, auto)
    for width in (6cm, 12cm) {
      let height(body) = measure(body, width: width).height
      for item in (
        award(award: [Merit award], date: [2025]),
        detail-line(title: [Service], content: [Graduate adviser]),
      ) {
        let gap = height(item + item) - 2 * height(item)
        assert(calc.abs(gap - par.leading.to-absolute()) < 0.01pt)
      }
    }
  }
  let expected-number(n) = {
    assert(n in (3, 8, 7), message: "reversed or explicit numbering lost")
    numbering("1.", n)
  }
  entry(title: [Positions], description: [
    #enum(reversed: true, numbering: expected-number, [First], enum.item(8, [Second]), [Third])
  ])
} else if scenario == "paper" {
  context {
    assert.eq(page.width, 8.5in)
    assert(calc.abs(page.height - 11in) < 0.01pt)
  }
} else if scenario == "metadata" {
  context {
    assert.eq(document.author, ("Dr. Jane Doe",))
    assert.eq(document.title.text, "Dr. Jane Doe — Curriculum vitae")
  }
} else if scenario == "paragraph" {
  block(height: 555pt)[Previous content]
  entry(title: [Position #metadata(none) <position>], description: [
    #metadata(none) <start> #lorem(150) #metadata(none) <end>
  ])
  context {
    let p(lbl) = query(lbl).first().location().page()
    assert.eq(p(<start>), p(<end>), message: "paragraph split across pages")
    assert.eq(p(<position>), p(<start>), message: "header separated from paragraph")
    assert.eq(p(<start>), 2, message: "fixture must exercise a page break")
  }
} else if scenario == "dates" {
  assert.eq(_normalize-date("From 2016-2020 (part-time); 2021 - present"), "From 2016–2020 (part-time); 2021–present")
  assert.eq(_normalize-date("2026-11-29; id2016-2020; 2016-2020abc"), "2026-11-29; id2016-2020; 2016-2020abc")
}
