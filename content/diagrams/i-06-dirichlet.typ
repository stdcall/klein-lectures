#import "@preview/cetz:0.5.2"

// The smooth competitor is the quadratic interpolant through A,C,B;
// the dashed broken line has the limiting minimal length, but a corner at C.
#let dirichlet-counterexample() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  let a = (-2, 0)
  let c = (0, .8)
  let b = (1.7, .1)
  let height(x) = (
    .8 * (x + 2) * (x - 1.7) / (2 * (-1.7)) + .1 * (x + 2) * x / (3.7 * 1.7)
  )
  let pts = range(101).map(j => {
    let x = -2 + 3.7 * j / 100
    (x, height(x))
  })
  line(..pts, stroke: 1pt)
  line(a, c, b, stroke: (paint: black, thickness: .6pt, dash: "dashed"))
  for (p, label, off) in (
    (a, [$A$], (-.17, -.05)),
    (b, [$B$], (.18, 0)),
    (c, [$C$], (0, .2)),
  ) {
    circle(p, radius: .04, fill: white, stroke: .65pt)
    content((p.at(0) + off.at(0), p.at(1) + off.at(1)), label)
  }
})
