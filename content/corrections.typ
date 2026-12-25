#set document(
  title: "Феликс Клейн. Лекции о развитии математики в XIX столетии. Исправления",
  author: "Редакция электронного издания",
  date: none,
)
#let data = json("../corrections.json").entries
#let ink = rgb("201e1c")
#let accent = rgb("7d3029")
#set page(
  width: 160mm,
  height: 228mm,
  margin: (x: 17mm, top: 17mm, bottom: 18mm),
  numbering: "1",
  footer: context {
    set text(size: 9pt)
    let n = counter(page).get().first()
    let title = [Ф. Клейн. Лекции о развитии математики в XIX столетии]
    if calc.odd(n) {
      [#title #h(1fr) #strong(str(n))]
    } else {
      [#strong(str(n)) #h(1fr) #title]
    }
  },
)
#set text(
  font: ("Libertinus Serif", "STIX Two Math"),
  size: 10.5pt,
  lang: "ru",
  fill: ink,
)
#show math.equation: set text(font: "STIX Two Math")
#set par(leading: .47em, spacing: .55em)
#show heading.where(level: 1): it => block(
  above: 0pt,
  below: 1.2em,
  sticky: true,
  text(size: 19pt, weight: "bold", it.body),
)
#show heading.where(level: 2): it => block(
  above: 1.4em,
  below: .85em,
  sticky: true,
  text(fill: accent, size: 14pt, weight: "bold", it.body),
)
#let reading(s) = eval(s, mode: "markup")
#let caption(s) = {
  let chunks = s.split("$")
  assert(calc.odd(chunks.len()))
  for (i, chunk) in chunks.enumerate() {
    if calc.odd(i) { reading("$" + chunk + "$") } else { chunk }
  }
}
#let evidence(s) = {
  let chunks = s.split("DOI ")
  caption(chunks.first())
  if chunks.len() == 2 {
    let doi = chunks.last().trim(".", at: end)
    let uri = "https://doi.org/" + doi
    box(link(uri, uri))
  }
}

#let record(item) = block(
  width: 100%,
  breakable: false,
  above: .9em,
  below: .6em,
  stroke: (top: .36pt + rgb("b4a9a0")),
  inset: (top: .72em),
  {
    set par(spacing: .5em)
    [*С.~#item.printed_page. #caption(item.place)* #h(1fr) #text(
        size: 9pt,
        fill: accent,
        item.id,
      )]
    // Дроби и крупные знаки могут выступать за край строки ячейки.
    let reserve(s) = if s.contains("$") { .28em } else { 0pt }
    let before = reserve(item.original)
    let after = reserve(item.corrected)
    block(
      above: .55em + before + reserve(item.place),
      below: .55em + after + reserve(item.reason),
      grid(
        columns: (22mm, 1fr),
        row-gutter: .56em + before + after,
        text(fill: accent, [Напечатано]), reading(item.original),
        text(fill: accent, [Следует]), reading(item.corrected),
      ),
    )
    reading(item.reason)
    if item.verified_by != "Текст издания" {
      parbreak()
      text(size: 9.5pt, style: "italic", evidence(item.verified_by))
    }
  },
)

#text(size: 12pt)[Феликс Клейн]
#v(.2em)
#text(size: 13pt, style: "italic")[Лекции о развитии математики в XIX столетии]
#v(.9em)
= Исправления к двум томам

Страницы указаны по печатным изданиям первого тома («Наука», 1989) и второго
тома (Институт компьютерных исследований, 2003). Исправления внесены в текст
книги.

#let previous = none
#for item in data {
  if item.section != previous {
    if (
      previous != none
        and item.section.starts-with("Том II.")
        and previous.starts-with("Том I.")
    ) {
      pagebreak(weak: true)
    }
    heading(level: 2, item.section)
    previous = item.section
  }
  record(item)
}
