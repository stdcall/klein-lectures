#import "@preview/cetz:0.5.2"

#let modular-domain() = cetz.canvas(length: 28mm, {
  import cetz.draw: *
  let h = 1.8
  let arc(start, end) = range(81).map(j => {
    let a = start + (end - start) * j / 80
    (calc.cos(a), calc.sin(a))
  })
  let poly = ((-.5, h), (0, h), (0, 1)) + arc(90deg, 120deg)
  // Hatch the left half of {|Re ω|≤1/2, |ω|≥1}.
  let t = poly.map(p => (p.at(0) + p.at(1), p.at(1) - p.at(0)))
  let lo = calc.min(..t.map(p => p.at(1)))
  let hi = calc.max(..t.map(p => p.at(1)))
  for k in range(1, 35) {
    let y = lo + (hi - lo) * k / 35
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
      line(((a - y) / 2, (a + y) / 2), ((b - y) / 2, (b + y) / 2), stroke: .4pt)
    }
  }
  let base = calc.sqrt(3) / 2
  line((-.68, 0), (.68, 0), stroke: .7pt)
  line((0, 0), (0, h), stroke: .75pt)
  for x in (-.5, .5) {
    line((x, 0), (x, base), stroke: (thickness: .65pt, dash: "dashed"))
    line((x, base), (x, h), stroke: .9pt)
  }
  line(..arc(120deg, 60deg), stroke: 1pt)
  // Side pairings T: ω↦ω+1 and S: ω↦−1/ω, shown as annotation arcs.
  let upper = range(61).map(j => {
    let a = 180deg - 180deg * j / 60
    (.62 * calc.cos(a), 1.55 + .1 * calc.sin(a))
  })
  line(..upper, stroke: .7pt, mark: (start: ">", end: ">", scale: .4))
  let lower = range(61).map(j => {
    let a = 180deg + 180deg * j / 60
    (.23 * calc.cos(a), .91 + .045 * calc.sin(a))
  })
  line(..lower, stroke: .7pt, mark: (start: ">", end: ">", scale: .4))
  for (x, label) in ((-.5, [$-1/2$]), (0, [$0$]), (.5, [$1/2$])) {
    circle((x, 0), radius: .018, fill: white)
    content((x, -.12), label)
  }
})
