#import "@preview/cetz:0.5.2"

#let lambda-branches() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  let xmin = -1.8
  let xmax = 2.8
  let ymin = -1.5
  let ymax = 1.5
  // Preimage of the real J-axis: Im λ=0, Re λ=1/2, |λ|=1, |λ-1|=1.
  // Clip each 45° hatch line at every exact boundary crossing. The sign
  // of Im J alternates across precisely these four curves.
  for k in range(77) {
    let offset = -4.3 + k * .1
    let lo = calc.max(xmin, ymin - offset)
    let hi = calc.min(xmax, ymax - offset)
    if lo < hi {
      let xs = (lo, hi)
      for c in (0, 1) {
        let disc = 2 - (c + offset) * (c + offset)
        if disc >= 0 {
          for root in (
            (c - offset - calc.sqrt(disc)) / 2,
            (c - offset + calc.sqrt(disc)) / 2,
          ) {
            if root > lo and root < hi { xs.push(root) }
          }
        }
      }
      for root in (.5, -offset) { if root > lo and root < hi { xs.push(root) } }
      xs = xs.sorted()
      for j in range(xs.len() - 1) {
        let a = xs.at(j)
        let b = xs.at(j + 1)
        let x = (a + b) / 2
        let y = x + offset
        let sign = (
          y * (x - .5) * (x * x + y * y - 1) * ((x - 1) * (x - 1) + y * y - 1)
        )
        if sign > 0 and b - a > .00001 {
          line((a, a + offset), (b, b + offset), stroke: .4pt)
        }
      }
    }
  }
  circle((0, 0), radius: 1, stroke: 1pt)
  circle((1, 0), radius: 1, stroke: 1pt)
  line((xmin, 0), (xmax, 0), stroke: .75pt)
  line((.5, ymin), (.5, ymax), stroke: .75pt)
  content((1.05, 1.72), [$lambda$-плоскость])
  for (x, label) in (
    (-1, [$-1$]),
    (0, [$0$]),
    (.5, [$1/2$]),
    (1, [$1$]),
    (2, [$2$]),
  ) {
    content((x, -.13), box(fill: white, inset: .5pt, label))
  }
  for (x, label) in (
    (-1.3, [$J = 1$]),
    (-.38, [$J = infinity$]),
    (.24, [$J = 1$]),
    (1.38, [$J = infinity$]),
    (1.95, [$J = 1$]),
  ) {
    content((x, .16), box(fill: white, inset: .5pt, text(size: 8pt, label)))
  }
  let y = calc.sqrt(3) / 2
  content((.1, y + .3), box(fill: white, inset: .5pt)[$J = 0$])
  content((.05, -y + .2), box(fill: white, inset: .5pt)[$J = 0$])
  content((1.25, 1.22), box(fill: white, inset: .5pt)[$ (1 + i sqrt(3))/2 $])
  content((1.25, -1.22), box(fill: white, inset: .5pt)[$ (1 - i sqrt(3))/2 $])
})
