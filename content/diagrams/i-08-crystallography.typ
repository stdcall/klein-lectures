#import "@preview/cetz:0.5.2"

#let square-lattice() = cetz.canvas(length: 15mm, {
  import cetz.draw: *
  for n in range(3) {
    line((n, 0), (n, 2.12), stroke: .8pt)
    line((0, n), (2.12, n), stroke: .8pt)
  }
  line((.12, 1.5), (.88, 1.5), mark: (start: ">", end: ">", scale: .5))
  line((.5, 1.12), (.5, 1.88), mark: (start: ">", end: ">", scale: .5))
})

// A square and its midpoint/centre subdivision determine eight chambers.
// Reflections exchange the two colours; quarter-turns preserve colour.
#let crystal-domains() = cetz.canvas(length: 13mm, {
  import cetz.draw: *
  let mix(a, b) = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  let hatch(tri) = {
    // Rotated coordinates make the hatch lines have slope +1.
    let t = tri.map(p => (p.at(0) + p.at(1), p.at(1) - p.at(0)))
    let lo = calc.min(..t.map(p => p.at(1)))
    let hi = calc.max(..t.map(p => p.at(1)))
    for k in range(1, 13) {
      let y = lo + (hi - lo) * k / 13
      let xs = ()
      for j in range(3) {
        let a = t.at(j)
        let b = t.at(calc.rem(j + 1, 3))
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
  for (shift, mirror) in ((0, false), (3.15, true)) {
    for x in range(2) {
      for y in range(2) {
        let v = (
          (shift + x, y),
          (shift + x + 1, y),
          (shift + x + 1, y + 1),
          (shift + x, y + 1),
        )
        let o = (shift + x + .5, y + .5)
        let m = range(4).map(j => mix(v.at(j), v.at(calc.rem(j + 1, 4))))
        line(v.at(0), v.at(1), v.at(2), v.at(3), close: true, stroke: .7pt)
        line(v.at(0), v.at(2), stroke: .65pt)
        line(v.at(1), v.at(3), stroke: .65pt)
        if mirror or (x == 0 and y == 1) {
          line(m.at(0), m.at(2), stroke: .65pt)
          line(m.at(1), m.at(3), stroke: .65pt)
          for j in range(4) { hatch((o, v.at(j), m.at(j))) }
        }
      }
    }
    let a = (shift, 2)
    let m = (shift + .5, 2)
    let o = (shift + .5, 1.5)
    if mirror {
      line(a, m, o, close: true, stroke: 1.5pt)
    } else {
      line(o, a, m, stroke: 1.5pt)
      for (center, radius, start, end) in (
        ((.5, 1.5), .28, 180deg, 360deg),
        ((1.5, 1.5), .28, 180deg, 360deg),
        ((.5, 2), .27, 30deg, 150deg),
        ((1.5, 2), .27, 30deg, 150deg),
      ) {
        let pts = range(31).map(j => {
          let theta = start + (end - start) * j / 30
          (
            center.at(0) + radius * calc.cos(theta),
            center.at(1) + radius * calc.sin(theta),
          )
        })
        line(..pts, stroke: .65pt, mark: (start: ">", end: ">", scale: .4))
      }
    }
    content((shift + 1, -.28), text(size: 8pt)[Фундаментальная область])
    content((shift + 1, -.55), text(size: 8pt, if mirror {
      [группы $overline(G)$]
    } else {
      [группы $G$]
    }))
  }
})
