#import "names.typ": name-index, person
#let source(n) = metadata((kind: "source", file-page: n))
#let signature(place, author) = block(
  above: 1.15em,
  breakable: false,
  grid(
    columns: (1fr, auto),
    align: (left, right),
    place, emph(author),
  ),
)
#let note = footnote

#let closing(body) = context {
  let indent = (amount: par.first-line-indent.amount, all: true)
  block(breakable: false, par(first-line-indent: indent, body))
}

#let lead-in(first: false, body) = context {
  let indent = (amount: par.first-line-indent.amount, all: first)
  block(sticky: true, par(first-line-indent: indent, body))
}
#let editorial-notes = counter("editorial-notes")
#let ed-note(body) = {
  editorial-notes.step()
  context {
    let mark = "*" + str(editorial-notes.get().first()) + ")"
    footnote(numbering: _ => text(style: "normal", mark))[#body~—~_Прим. ред._]
    counter(footnote).update(n => n - 1)
  }
}
#let volume = heading.with(level: 1, outlined: false, bookmarked: true)
#let front(note: none, body) = heading(
  level: 2,
  numbering: none,
  supplement: note,
  body,
)
#let chapter(note: none, body) = heading(
  level: 2,
  numbering: (..n) => {
    let seq = n.pos()
    let style = if seq.first() == 1 { "I" } else { "1" }
    [Глава #numbering(style, seq.last()).]
  },
  supplement: note,
  body,
)
#let section = heading.with(level: 3, numbering: none)
#let part-title(note: none, body) = heading(
  level: 3,
  supplement: note,
  numbering: (..n) => numbering("A.", n.pos().last()),
  body,
)
#let next-division(n) = counter(heading).update((..levels) => {
  assert(n >= 1 and levels.pos().len() >= 3)
  levels.pos().slice(0, 3) + (n - 1,)
})
#let division = heading.with(
  level: 4,
  supplement: none,
  numbering: (..n) => numbering("I.", n.pos().last()),
)
#let para(level: 4, note: none, note-ref: none, body) = {
  assert(note == none or note-ref == none)
  heading(
    supplement: if note != none { footnote(note) } else { note-ref },
    level: level,
    numbering: (..n) => numbering("§ 1.", n.pos().last()),
    body,
  )
}
#let subpara = para.with(level: 5)
#let letter-subpara(note: none, body) = heading(
  level: 5,
  numbering: (..n) => numbering("a)", n.pos().last()),
  supplement: if note != none { footnote(note) },
  body,
)
#let numbered-subpara(note: none, body) = heading(
  level: 6,
  numbering: (..n) => numbering("1.", n.pos().last()),
  supplement: if note != none { footnote(note) },
  body,
)
#let subsubpara(note: none, body) = heading(
  level: 6,
  numbering: (..n) => numbering("a)", n.pos().last()),
  supplement: if note != none { footnote(note) },
  body,
)
#let subsubsubpara(note: none, body) = heading(
  level: 7,
  numbering: (..n) => numbering("1.", n.pos().last()),
  supplement: if note != none { footnote(note) },
  body,
)
#let topic(level, title) = heading(
  level: level,
  numbering: none,
  supplement: [Тема],
  title,
)
#let next-equation(n) = counter(math.equation).update(n - 1)
#let formula(body) = {
  if body.func() == math.equation { return body.body }
  let parts = body.children.filter(x => x.func() == math.equation)
  assert(parts.len() == 1 and parts.first().func() == math.equation)
  parts.first().body
}

#let equation(prime: false, suffix: "", body) = {
  let mark = if prime { "′" } else { suffix }
  math.equation(
    formula(body),
    block: true,
    numbering: n => [(#n#mark)],
  )
}

#let letter-equation(base, suffix, body) = {
  math.equation(
    formula(body) + counter(math.equation).update(n => n - 1),
    block: true,
    numbering: n => context {
      let number = counter(math.equation).at(base).first()
      [#sym.paren.l#number#suffix#sym.paren.r]
    },
  )
}

#let prime-equation(base, body) = letter-equation(base, "′", body)

#let symbol-equation(mark, body) = math.equation(
  formula(body) + counter(math.equation).update(n => n - 1),
  block: true,
  numbering: n => [(#mark)],
)

#let contents(vol, name) = {
  pagebreak(weak: true)
  heading(level: 2, outlined: false, bookmarked: true, supplement: none, name)
  set par(justify: false, first-line-indent: 0pt, leading: .45em)
  set text(size: 10.5pt)
  context {
    let volumes = query(heading.where(level: 1))
    let start = volumes.at(vol - 1).location().page()
    let stop = if volumes.len() > vol {
      volumes.at(vol).location().page()
    } else {
      99999
    }
    for el in query(heading) {
      let loc = el.location()
      if not el.outlined or loc.page() < start or loc.page() >= stop {
        continue
      }
      let depth = el.level - 2
      let title = if el.numbering == none {
        el.body
      } else {
        [#numbering(el.numbering, ..counter(heading).at(loc)) #el.body]
      }
      block(
        above: if depth == 0 { .9em } else { .44em },
        below: 0pt,
        breakable: false,
        inset: (left: depth * 1em),
        link(loc, grid(
          columns: (1fr, auto),
          column-gutter: .28em,
          align: (left, right + bottom),
          [#if depth == 0 { strong(title) } else { title }~#box(
              width: 1fr,
              repeat[. ],
            )],
          str(counter(page).at(loc).first()),
        )),
      )
    }
  }
}
