#import "@preview/cetz:0.5.2"

#let ideal-disks() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  let hatch(poly, count: 45) = {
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
  for shift in (0, 2.6) {
    // Ideal vertices at 90°,210°,330°. A side circle has centre twice
    // the unit vector towards its arc midpoint and radius sqrt(3), so
    // |centre|²=radius²+1: it meets the unit boundary orthogonally.
    let v = range(3).map(j => {
      let a = 90deg + 120deg * j
      (shift + calc.cos(a), calc.sin(a))
    })
    let arcs = range(3).map(j => {
      let mid = 150deg + 120deg * j
      let cx = shift + 2 * calc.cos(mid)
      let cy = 2 * calc.sin(mid)
      let p = v.at(j)
      let start = calc.atan2(p.at(0) - cx, p.at(1) - cy)
      range(81).map(k => {
        let a = start - 60deg * k / 80
        (cx + calc.sqrt(3) * calc.cos(a), cy + calc.sqrt(3) * calc.sin(a))
      })
    })
    circle((shift, 0), radius: 1, stroke: .8pt)
    if shift == 0 {
      hatch(arcs.fold((), (acc, pts) => acc + pts))
    } else {
      for pts in arcs { hatch(pts.slice(0, 41) + ((shift, 0),), count: 20) }
      for j in range(3) {
        line(v.at(j), arcs.at(calc.rem(j + 1, 3)).at(40), stroke: .7pt)
      }
    }
    for pts in arcs { line(..pts, stroke: 1pt) }
  }
})

#let ideal-half-planes() = cetz.canvas(length: 23mm, {
  import cetz.draw: *
  let arc(cx, r, start, end) = range(81).map(j => {
    let a = start + (end - start) * j / 80
    (cx + r * calc.cos(a), r * calc.sin(a))
  })
  let hatch(poly, count: 45) = {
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
  let h = 1.8
  let base = arc(-.5, .5, 180deg, 0deg)
  hatch(((-1, h), (-1, 0)) + base + ((0, h),))
  line((-1.2, 0), (.2, 0), stroke: .7pt)
  line((-1, h), (-1, 0), stroke: .9pt)
  line((0, h), (0, 0), stroke: .9pt)
  line(..base, stroke: 1pt)
  content((-1, -.15), [$-1$])
  content((0, -.15), [$0$])
  // The Cayley image of the subdivided ideal triangle has vertices 0,1,∞.
  // Its three hyperbolic altitudes are x=1/2, |z|=1 and |z-1|=1.
  let s = 1.3
  let base2 = arc(s + .5, .5, 180deg, 0deg)
  let left = arc(s + 1, 1, 180deg, 90deg)
  let right = arc(s, 1, 90deg, 0deg)
  hatch(
    ((s + .5, h), (s + 1, h), (s + 1, 1)) + arc(s + 1, 1, 90deg, 120deg),
    count: 24,
  )
  hatch(arc(s + 1, 1, 180deg, 120deg) + arc(s, 1, 60deg, 90deg), count: 25)
  hatch(arc(s + .5, .5, 90deg, 0deg) + arc(s, 1, 0deg, 60deg), count: 25)
  line((s - .2, 0), (s + 1.2, 0), stroke: .7pt)
  for x in (s, s + .5, s + 1) { line((x, 0), (x, h), stroke: .8pt) }
  line(..base2, stroke: 1pt)
  line(..left, stroke: .9pt)
  line(..right, stroke: .9pt)
  circle((s + .5, 0), radius: .025, fill: white)
  content((s, -.15), [$0$])
  content((s + .5, -.15), [$1/2$])
  content((s + 1, -.15), [$1$])
})
