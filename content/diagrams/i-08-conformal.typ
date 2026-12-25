#import "@preview/cetz:0.5.2"

#let half-plane-triangle() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  let hatch(poly, count: 40) = {
    let t = poly.map(p => (p.at(0) + p.at(1), p.at(1) - p.at(0)))
    let lo = calc.min(..t.map(p => p.at(1)))
    let hi = calc.max(..t.map(p => p.at(1)))
    for k in range(1, count) {
      let y = lo + (hi - lo) * k / count
      let xs = ()
      for j in range(t.len()) {
        let a = t.at(j)
        let b = t.at(calc.rem(j + 1, t.len()))
        if (
          a.at(1) != b.at(1)
            and y >= calc.min(a.at(1), b.at(1))
            and y <= calc.max(a.at(1), b.at(1))
        ) {
          xs.push(
            a.at(0) + (y - a.at(1)) * (b.at(0) - a.at(0)) / (b.at(1) - a.at(1)),
          )
        }
      }
      if xs.len() >= 2 {
        let a = calc.min(..xs)
        let b = calc.max(..xs)
        line(
          ((a - y) / 2, (a + y) / 2),
          ((b - y) / 2, (b + y) / 2),
          stroke: .4pt,
        )
      }
    }
  }
  // Each side is the minor circle arc through two vertices. The centre is
  // the chord midpoint plus a signed multiple of its unit left normal.
  let arc(a, b, offset) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let c = (
      (a.at(0) + b.at(0)) / 2 - offset * dy / len,
      (a.at(1) + b.at(1)) / 2 + offset * dx / len,
    )
    let r = calc.sqrt((len / 2) * (len / 2) + offset * offset)
    let start = calc.atan2(a.at(0) - c.at(0), a.at(1) - c.at(1))
    let end = calc.atan2(b.at(0) - c.at(0), b.at(1) - c.at(1))
    let delta = end - start
    if delta > 180deg { delta -= 360deg }
    if delta < -180deg { delta += 360deg }
    range(81).map(j => {
      let t = start + delta * j / 80
      (c.at(0) + r * calc.cos(t), c.at(1) + r * calc.sin(t))
    })
  }
  hatch(((-4, .25), (-1, .25), (-1, 1.4), (-4, 1.4)))
  line((-4.2, .25), (-.8, .25), stroke: .75pt)
  for x in (-3.5, -1.65) {
    line((x - .15, .25), (x + .15, .25), mark: (end: ">", scale: .4))
  }
  for (x, label) in ((-3.1, [$0$]), (-2.15, [$1$])) {
    circle((x, .25), radius: .045, fill: white)
    content((x, .04), label)
  }
  content((-.95, .04), [$infinity$])
  content((-2.5, 1.67), [$z$-плоскость])
  let a = (0, 0)
  let b = (2, .35)
  let c = (1.35, 1.8)
  let arcs = (arc(a, b, 2.8), arc(b, c, -1.1), arc(c, a, 1.5))
  let poly = arcs.fold((), (acc, pts) => acc + pts)
  hatch(poly)
  for pts in arcs {
    line(..pts, stroke: 1pt)
    line(..pts.slice(39, 43), stroke: .8pt, mark: (end: ">", scale: .4))
  }
  content((1.1, 2.06), [$zeta$-плоскость])
  content((-.25, -.15), [$lambda pi$])
  content((2.3, .35), [$mu pi$])
  content((1.7, 1.8), [$nu pi$])
})

#let reflected-triangle() = cetz.canvas(length: 16mm, {
  import cetz.draw: *
  let a = (0, 1)
  let b = (1, 0)
  let c = (1.5, 1.25)
  let v = (a, b, c)
  let reflect(p, q, r) = {
    let dx = r.at(0) - q.at(0)
    let dy = r.at(1) - q.at(1)
    let t = (
      ((p.at(0) - q.at(0)) * dx + (p.at(1) - q.at(1)) * dy)
        / (dx * dx + dy * dy)
    )
    (2 * (q.at(0) + t * dx) - p.at(0), 2 * (q.at(1) + t * dy) - p.at(1))
  }
  for j in range(3) {
    let p = v.at(j)
    let q = v.at(calc.rem(j + 1, 3))
    let r = v.at(calc.rem(j + 2, 3))
    line(q, reflect(p, q, r), r, stroke: .8pt)
  }
  // Parallel affine segments inside ABC, entirely determined by its edges.
  for k in range(1, 22) {
    let t = k / 22
    let p = (a.at(0) * (1 - t) + b.at(0) * t, a.at(1) * (1 - t) + b.at(1) * t)
    let q = (a.at(0) * (1 - t) + c.at(0) * t, a.at(1) * (1 - t) + c.at(1) * t)
    line(p, q, stroke: .4pt)
  }
  line(a, b, c, close: true, stroke: 1pt)
})
