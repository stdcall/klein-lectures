#import "@preview/cetz:0.5.2"

// One of the four triples of lines; three distinct marked points per side.
#let flex-triangle() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  let a = (0, calc.sqrt(3))
  let b = (-1, 0)
  let c = (1, 0)
  let at(p, q, t) = (
    p.at(0) + t * (q.at(0) - p.at(0)),
    p.at(1) + t * (q.at(1) - p.at(1)),
  )
  set-style(stroke: .7pt)
  for (p, q) in ((a, b), (a, c), (b, c)) {
    line(at(p, q, -.12), at(p, q, 1.12))
    for t in (.25, .5, .75) {
      circle(at(p, q, t), radius: .045, fill: white)
    }
  }
})
