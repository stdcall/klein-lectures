#import "@preview/cetz:0.5.2"

// Real locus y² = 4(x-e₁)(x-e₂)(x-e₃), with e₁+e₂+e₃=0.
#let cubic-figure(tangents: false) = cetz.canvas(length: 10mm, {
  import cetz.draw: *
  let e3 = -1.5
  let e2 = 0
  let e1 = 1.5
  let y(x) = .4 * calc.sqrt(calc.max(0, (x - e3) * (x - e2) * (x - e1)))
  let oval = range(161).map(i => {
    let theta = i / 160 * 360deg
    let x = e3 + (e2 - e3) * (1 - calc.cos(theta)) / 2
    (x, if theta <= 180deg { y(x) } else { -y(x) })
  })
  let branch = range(101).map(i => {
    let t = -1.35 + i / 100 * 2.7
    let x = e1 + t * t
    (x, .4 * t * calc.sqrt((x - e3) * (x - e2)))
  })
  set-style(stroke: .7pt, content: (padding: 2pt))
  line((e3 - .5, 0), (e1 + 2.6, 0), mark: (end: ">"))
  line(..oval, stroke: 1pt)
  line(..branch, stroke: 1pt)
  if tangents {
    for x in (e3, e2, e1) { line((x, -1.3), (x, 1.3), stroke: .55pt) }
  }
  for (x, label) in ((e3, $e_3$), (e2, $e_2$), (e1, $e_1$)) {
    circle((x, 0), radius: .065, fill: white)
    content((x, -.06), label, anchor: "north")
  }
  content((e1 + 2.6, 0), $x$, anchor: "north")
})

#let division-figure() = cetz.canvas(length: 13mm, {
  import cetz.draw: *
  let point(i, j) = (i + .32 * j, .6 * j)
  set-style(stroke: .6pt)
  for i in range(4) { line(point(i, 0), point(i, 3.15)) }
  for j in range(4) { line(point(0, j), point(3.12, j)) }
  for i in range(3) {
    for j in range(3) { circle(point(i, j), radius: .045, fill: white) }
  }
})
