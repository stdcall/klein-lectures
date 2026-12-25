#import "@preview/cetz:0.5.2"

#let spherical-reflection() = cetz.canvas(length: 15mm, {
  import cetz.draw: *
  // Orthographic projection with orthonormal horizontal/vertical screen axes.
  let tilt = .35
  let c = calc.sqrt(1 - tilt * tilt)
  let theta = 30deg
  let proj(p) = (
    calc.cos(theta) * p.at(0) + calc.sin(theta) * p.at(1),
    -tilt * calc.sin(theta) * p.at(0)
      + tilt * calc.cos(theta) * p.at(1)
      + c * p.at(2),
  )
  let mix(a, b, t) = range(3).map(j => a.at(j) + t * (b.at(j) - a.at(j)))
  let h = .6
  let r = calc.sqrt(1 - h * h)
  let pole = (0, 0, 1 / h)
  let q = (.3, .1, calc.sqrt(1 - .3 * .3 - .1 * .1))
  let d = range(3).map(j => q.at(j) - pole.at(j))
  // One root of |P+t(Q-P)|²=1 is t=1; their product gives the other root.
  let t = (1 / (h * h) - 1) / d.map(x => x * x).sum()
  let q2 = mix(pole, q, t)
  let extra = mix(pole, q, t + .3)
  circle((0, 0), radius: 1, stroke: .85pt)
  for axis in ((1, 0, 0), (0, -1, 0), (0, 0, 1)) {
    line((0, 0), proj(axis), stroke: (thickness: .65pt, dash: "dashed"))
    let end = axis.map(x => 1.45 * x)
    line(proj(axis), proj(end), stroke: .7pt, mark: (end: ">", scale: .45))
  }
  let phi = -60deg
  let half = calc.acos(-tilt * h / (c * r))
  let arc(start, end, hidden: false) = {
    let pts = range(101).map(j => {
      let a = start + (end - start) * j / 100
      proj((r * calc.cos(a), r * calc.sin(a), h))
    })
    line(..pts, stroke: if hidden {
      (thickness: .8pt, dash: "dashed")
    } else {
      1pt
    })
  }
  arc(phi - half, phi + half)
  arc(phi + half, phi - half + 360deg, hidden: true)
  line(proj(mix(pole, q, -.1)), proj(q), stroke: .75pt)
  line(proj(q), proj(q2), stroke: (thickness: .75pt, dash: "dashed"))
  line(proj(q2), proj(extra), stroke: .75pt, mark: (end: ">", scale: .45))
  for p in (pole, q, q2) {
    circle(proj(p), radius: .04, fill: white, stroke: .7pt)
  }
  content((-.18, proj(pole).at(1)), [$P$])
})
