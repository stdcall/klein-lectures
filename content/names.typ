// Сведения о статье и месте упоминания хранятся вместе.
#let person(name, order, key: none, main: false) = metadata((
  kind: "person",
  name: name,
  order: order,
  key: key,
  main: main,
))

#let index-line(name, entries) = {
  let numbers = entries.keys().map(int).sorted()
  let at(n) = entries.at(str(n))
  let number(n) = {
    let v = at(n)
    link(v.pos, text(weight: if v.main { "bold" } else { "regular" }, str(n)))
  }
  let spans = ()
  let first = numbers.first()
  let last = first
  let emit(start, stop) = {
    if start == stop {
      number(start)
    } else if start + 1 == stop {
      [#number(start), #number(stop)]
    } else {
      [#number(start)–#number(stop)]
    }
  }
  for n in numbers.slice(1) {
    if n != last + 1 or at(last).main != at(n).main {
      spans.push(emit(first, last))
      first = n
    }
    last = n
  }
  spans.push(emit(first, last))
  let mark = text(weight: "semibold", name)
  block(
    above: .48em,
    below: 0pt,
    breakable: true,
    par(hanging-indent: 1.15em, [#mark~#spans.join([, ])]),
  )
}

#let name-index(vol) = context {
  let start = query(heading.where(level: 1)).at(vol - 1).location().page()
  let end = here().page()
  let people = (:)
  for mark in query(metadata) {
    let v = mark.value
    if type(v) != dictionary or v.at("kind", default: "") != "person" {
      continue
    }
    if mark.location().page() < start or mark.location().page() > end {
      continue
    }
    let pos = if v.key == none {
      mark.location()
    } else {
      query(v.key).first().location()
    }
    let n = str(counter(page).at(pos).first())
    let entry = people.at(v.name, default: (order: v.order, pages: (:)))
    let prior = entry.pages.at(n, default: none)
    if prior == none or (v.main and not prior.main) {
      entry.pages.insert(n, (pos: pos, main: v.main))
    }
    people.insert(v.name, entry)
  }
  set text(size: if vol == 1 { 11pt } else { 10pt })
  set par(leading: .35em, first-line-indent: 0pt, justify: false)
  let names = people.keys().sorted(key: n => people.at(n).order)
  let column(start, end) = {
    let previous = none
    for name in names.slice(start, end) {
      let letter = name.first()
      if previous != none and letter != previous { v(.46em) }
      index-line(name, people.at(name).pages)
      previous = letter
    }
  }
  if vol == 1 {
    column(0, names.len())
  } else {
    // Во втором томе за двумя колонками следует общая полоса выходных
    // сведений. Каждую пару колонок делим между статьями по их высоте.
    let top = here().position().y
    layout(size => {
      let gap = 5mm
      let w = (size.width - gap) / 2
      let height(a, b) = measure(width: w, column(a, b)).height
      let count = names.len()
      let last-fit(a, limit) = {
        let l = a
        let r = count + 1
        while r > l + 1 {
          let m = calc.floor((l + r) / 2)
          if height(a, m) <= limit { l = m } else { r = m }
        }
        calc.min(count, calc.max(l, a + 1))
      }

      let start = 0
      let space = size.height - (top - page.margin.top) - 2 * text.size
      while start < count {
        let pivot = last-fit(start, space)
        let end = last-fit(pivot, space)
        let left = start
        let right = end
        let error = space * 2
        while left <= right {
          let m = calc.floor((left + right) / 2)
          let a = height(start, m)
          let b = height(m, end)
          let diff = calc.abs(a - b)
          if diff < error and calc.max(a, b) <= space {
            pivot = m
            error = diff
          }
          if a < b { left = m + 1 } else { right = m - 1 }
        }
        block(width: 100%, breakable: false, grid(
          columns: (1fr, 1fr),
          gutter: gap,
          column(start, pivot), column(pivot, end),
        ))
        start = end
        space = size.height
      }
    })
  }
}
