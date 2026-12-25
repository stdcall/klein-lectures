#import "@preview/cetz:0.5.2"

#let pascal-figure() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  let point(a) = (calc.cos(a * 1deg), calc.sin(a * 1deg))
  let meet(a, b, c, d) = {
    let v = (b.at(0) - a.at(0), b.at(1) - a.at(1))
    let w = (d.at(0) - c.at(0), d.at(1) - c.at(1))
    let det = v.at(0) * w.at(1) - v.at(1) * w.at(0)
    let t = (
      ((c.at(0) - a.at(0)) * w.at(1) - (c.at(1) - a.at(1)) * w.at(0)) / det
    )
    (a.at(0) + t * v.at(0), a.at(1) + t * v.at(1))
  }
  let a = point(170)
  let b = point(95)
  let c = point(60)
  let d = point(30)
  let e = point(-5)
  let f = point(-100)
  let p = meet(a, e, b, d)
  let q = meet(f, d, a, c)
  let r = meet(f, e, b, c)
  circle((0, 0), radius: 1, stroke: 1pt)
  for ends in ((a, p), (f, q), (f, r), (b, p), (a, q), (b, r)) {
    line(..ends, stroke: .5pt)
  }
  let extend(a, b, t) = (
    a.at(0) + (b.at(0) - a.at(0)) * t,
    a.at(1) + (b.at(1) - a.at(1)) * t,
  )
  line(extend(p, q, -.35), extend(p, q, 1.15), stroke: 1pt)
  for (pos, body) in ((p, $P$), (q, $Q$), (r, $R$)) {
    circle(pos, radius: .025, fill: white, stroke: .7pt)
    content(pos, body, anchor: "west", padding: 3pt)
  }
  for (pos, body) in (
    ((-.4, -.04), $p$),
    ((.05, -.4), $q$),
    ((.45, -.5), $r$),
    ((.35, .49), $p'$),
    ((-.4, .65), $q'$),
    ((.8, .85), $r'$),
  ) {
    content(pos, body, padding: 1pt)
  }
})
