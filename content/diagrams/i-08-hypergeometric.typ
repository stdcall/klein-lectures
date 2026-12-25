#import "@preview/cetz:0.5.2"

#let hypergeometric-disks() = cetz.canvas(length: 15mm, {
  import cetz.draw: *
  // Unit circles centred at the two singularities 0 and 1 meet at
  // x=1/2, y=±sqrt(3)/2. Their common chord is the half-plane boundary.
  circle((0, 0), radius: 1, stroke: .9pt)
  circle((1, 0), radius: 1, stroke: .9pt)
  line((.5, -1.2), (.5, 1.2), stroke: .7pt)
  for (p, label) in (((0, 0), [$0$]), ((1, 0), [$1$])) {
    circle(p, radius: .045, fill: white, stroke: .7pt)
    content((p.at(0) + .17, -.08), label)
  }
  content((-.62, .55), [$E_0$])
  content((1.62, .55), [$E_1$])
})
