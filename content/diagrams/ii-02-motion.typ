#import "@preview/cetz:0.5.2"

// All curves are sampled from their defining geometry, not traced.
#let plus(a, b) = a.zip(b).map(((x, y)) => x + y)
#let times(a, s) = a.map(x => x * s)
#let project(p) = (p.at(0) - .55 * p.at(1), p.at(2) + .45 * p.at(1))
#let samples(f, a, b, n: 100) = range(n + 1).map(k => f(a + (b - a) * k / n))

#let galilean-rigidity() = cetz.canvas(length: 16mm, {
  import cetz.draw: *
  set-style(stroke: .7pt)
  line((0, 0), (3.4, 0), mark: (end: ">"))
  line((0, 0), (0, 3.2), mark: (end: ">"))
  content((3.45, .16), $x$)
  content((.13, 3.2), $t$)
  let x(t) = 1.25 + .22 * calc.sin(2 * calc.pi * t / 2.8)
  for offset in (0, 1.05) {
    line(..samples(t => (x(t) + offset, t), 0, 3), stroke: 1pt)
  }
  for t in (.55, 1.15, 1.75, 2.35, 2.9) {
    line((x(t), t), (x(t) + 1.05, t))
  }
})

// A circle is the evolute. The two involutes E+(s-Ru)T have common
// normals tangent to that circle: I'_s=-(s-Ru)E/R.
#let normal-trajectories() = cetz.canvas(length: 18mm, {
  import cetz.draw: *
  set-style(stroke: .7pt)
  let e(u) = (calc.cos(u), calc.sin(u))
  let tangent(u) = (-calc.sin(u), calc.cos(u))
  let involute(u, s) = plus(e(u), times(tangent(u), s - u))
  line(..samples(e, -.35, 1.05), stroke: 1pt)
  for s in (1.7, 2.35) {
    line(..samples(u => involute(u, s), -.25, 1), stroke: 1pt)
  }
  for u in (-.2, .2, .6, 1) {
    line(e(u), involute(u, 2.6))
  }
  for (s, label) in ((1.7, [(1)]), (2.35, [(2)])) {
    content(involute(-.25, s), label, anchor: "south", padding: 3pt)
  }
})

// A space curve p(s)=(.2(1-cos(2s)),0,s), and its normal discs.
#let world(s) = (.2 * (1 - calc.cos(2 * s)), 0, s)
#let normal-basis(s) = {
  let dx = .4 * calc.sin(2 * s)
  let norm = calc.sqrt(1 + dx * dx)
  ((1 / norm, 0, -dx / norm), (0, 1, 0))
}
#let disc-point(s, a, r: .82) = {
  let (u, v) = normal-basis(s)
  plus(world(s), plus(times(u, r * calc.cos(a)), times(v, r * calc.sin(a))))
}
#let normal-planes() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  set-style(stroke: .7pt)
  for (a, b) in ((0, 1.05), (1.3, 2.35), (2.6, 2.8)) {
    line(..samples(s => project(world(s)), a, b), stroke: 1pt)
  }
  for (a, b) in ((1.05, 1.3), (2.35, 2.6)) {
    line(..samples(s => project(world(s)), a, b), stroke: (
      thickness: 1pt,
      dash: "dashed",
    ))
  }
  for (s, body) in ((0, $p$), (1.3, $p'$), (2.6, $p''$)) {
    line(
      ..samples(a => project(disc-point(s, a)), 0, 2 * calc.pi),
      stroke: .8pt,
    )
    let p = project(world(s))
    circle(p, radius: .025, fill: black)
    content(p, body, anchor: "west", padding: 4pt)
  }
})

#let normal-displacement() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  set-style(stroke: .7pt)
  line(..samples(s => project(world(s)), 0, 2.6), stroke: 1pt)
  for (s, p-label, plane-label, azimuth) in (
    (0, $p$, $l = 0$, .25),
    (2.6, $p'$, $E'$, 2.25),
  ) {
    line(..samples(a => project(disc-point(s, a, r: 1)), 0, 2 * calc.pi))
    let p = project(world(s))
    let q = project(disc-point(s, azimuth, r: .6))
    line(p, q, mark: (end: ">"), stroke: .9pt)
    content(p, p-label, anchor: "east", padding: 4pt)
    content(
      project(disc-point(s, 0, r: 1.12)),
      plane-label,
      anchor: "west",
      padding: 3pt,
    )
  }
})

// Three quarter-turns transport a plane around a spherical triangle.
// A,A'' lie on the equator and A' is the north pole. All arcs have
// radius one and their defining meridian azimuths differ by phi.
#let normal-holonomy() = cetz.canvas(length: 26mm, {
  import cetz.draw: *
  set-style(stroke: .7pt)
  let azimuths = (3.7, 5.5)
  let pole = (0, 0, 1)
  let equator(a) = (calc.cos(a), calc.sin(a), 0)
  let meridian(a, u) = (
    calc.cos(a) * calc.cos(u),
    calc.sin(a) * calc.cos(u),
    calc.sin(u),
  )
  line(..samples(a => project(equator(a)), 0, 2 * calc.pi))
  for (a, body) in azimuths.zip(($A$, $A''$)) {
    let p = project(equator(a))
    line((0, 0), p)
    line(..samples(u => project(meridian(a, u)), 0, calc.pi), stroke: .8pt)
    content(p, body, anchor: "north", padding: 3pt)
  }
  line((0, 0), project(pole))
  content(project(pole), $A'$, anchor: "south", padding: 3pt)
  content((.14, .04), $P$, anchor: "west", padding: 2pt)
  line(
    ..samples(
      a => project(times(equator(a), .27)),
      azimuths.at(0),
      azimuths.at(1),
    ),
    mark: (end: ">"),
  )
  let mid = (azimuths.at(0) + azimuths.at(1)) / 2
  content(
    project(times(equator(mid), .17)),
    $phi$,
    anchor: "north",
    padding: 3pt,
  )
})
