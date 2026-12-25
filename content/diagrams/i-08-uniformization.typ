#import "@preview/cetz:0.5.2"

#let modular-coverings() = cetz.canvas(length: 20mm, {
  import cetz.draw: *
  let h = 1.8
  let arc(cx, r, start, end) = range(81).map(j => {
    let a = start + (end - start) * j / 80
    (cx + r * calc.cos(a), r * calc.sin(a))
  })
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
  for (s, subdivided) in ((0, false), (2.9, true)) {
    if subdivided {
      for lo in (s - 1, s) {
        hatch(
          ((lo + .5, h), (lo + 1, h), (lo + 1, 1))
            + arc(lo + 1, 1, 90deg, 120deg),
          count: 24,
        )
        hatch(
          arc(lo + 1, 1, 180deg, 120deg) + arc(lo, 1, 60deg, 90deg),
          count: 25,
        )
        hatch(
          arc(lo + .5, .5, 90deg, 0deg) + arc(lo, 1, 0deg, 60deg),
          count: 25,
        )
        line((lo + .5, 0), (lo + .5, h), stroke: .65pt)
        line(..arc(lo + 1, 1, 180deg, 90deg), stroke: .75pt)
        line(..arc(lo, 1, 90deg, 0deg), stroke: .75pt)
      }
    } else {
      hatch(
        ((s - 1, h), (s - 1, 0)) + arc(s - .5, .5, 180deg, 0deg) + ((s, h),),
      )
    }
    line((s - 1.15, 0), (s + 1.15, 0), stroke: .7pt)
    for x in (s - 1, s, s + 1) { line((x, 0), (x, h), stroke: .85pt) }
    line(..arc(s - .5, .5, 180deg, 0deg), stroke: 1pt)
    line(..arc(s + .5, .5, 180deg, 0deg), stroke: 1pt)
    let upper = range(61).map(j => {
      let a = 180deg - 180deg * j / 60
      (s + 1.15 * calc.cos(a), 1.53 + .08 * calc.sin(a))
    })
    line(..upper, stroke: .7pt, mark: (start: ">", end: ">", scale: .4))
    let lower = range(61).map(j => {
      let a = 150deg + 240deg * j / 60
      (s + .24 * calc.cos(a), .02 + .22 * calc.sin(a))
    })
    line(..lower, stroke: .7pt, mark: (start: ">", end: ">", scale: .4))
    content((s + 1.15, h + .1), text(size: 9pt, if subdivided {
      [$omega(J)$]
    } else {
      [$omega(lambda)$]
    }))
    for (x, label) in ((s - 1, [$-1$]), (s, [$0$]), (s + 1, [$1$])) {
      content((x, -.14), box(fill: white, inset: .5pt, label))
    }
    if subdivided {
      for (x, label) in ((s - .5, [$-1/2$]), (s + .5, [$1/2$])) {
        circle((x, 0), radius: .025, fill: white)
        content((x, -.14), box(fill: white, inset: .5pt, label))
      }
    }
  }
})
