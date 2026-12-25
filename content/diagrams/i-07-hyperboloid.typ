#import "@preview/cetz:0.5.2"

#let projection-quadric() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  // Hyperbolic paraboloid z=xy, projectively equivalent to a ruled
  // one - sheeted hyperboloid. O=(0,0,1,0) in homogeneous coordinates;
  // its two generators meet the projection plane in the marked points.
  let o = (0, 2.4)
  let o1 = (-.8, 0)
  let o2 = (.9, .15)
  set-style(stroke: .7pt, content: (padding: 2pt))
  line((-2, -.8), (1.6, -.8), (2.3, 1.3), (-1.3, 1.3), close: true)
  line((-.18, 2.85), o2)
  line((.15, 2.85), o1)
  // A conic through both fundamental points: the unit circle after
  // an affine map taking (-1,0),(1,0) to O₁,O₂.
  let conic(t) = {
    let mid = ((o1.at(0) + o2.at(0)) / 2, (o1.at(1) + o2.at(1)) / 2)
    (
      mid.at(0) + .85 * calc.cos(t) + .3 * calc.sin(t),
      mid.at(1) + .075 * calc.cos(t) + .6 * calc.sin(t),
    )
  }
  line(..range(121).map(i => conic(i / 120 * 360deg)), stroke: 1pt)
  line((-1.4, -.6 * .15 / 1.7), (1.5, 2.3 * .15 / 1.7), stroke: (
    dash: "dash-dotted",
  ))
  for slope in (-.6, .6) {
    line((-1.35, -.55 * slope), (-.25, .55 * slope), stroke: (dash: "dashed"))
  }
  for (p, label) in ((o, $O$), (o1, $O_1$), (o2, $O_2$)) {
    circle(p, radius: .05, fill: white)
    content(
      p,
      label,
      anchor: if p == o {
        "east"
      } else if p == o1 {
        "north-east"
      } else {
        "south-west"
      },
      padding: if p == o1 { 7pt } else { 5pt },
    )
  }
})

#let coordinate-triangle() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  let a = (0, 0)
  let b = (.5, 1.6)
  let c = (2.1, 1.6)
  let extended(p, q) = {
    let d = (q.at(0) - p.at(0), q.at(1) - p.at(1))
    line(
      (p.at(0) - .07 * d.at(0), p.at(1) - .07 * d.at(1)),
      (q.at(0) + .09 * d.at(0), q.at(1) + .09 * d.at(1)),
    )
  }
  set-style(stroke: .65pt, content: (padding: 2pt))
  extended(a, b)
  extended(a, c)
  extended(b, c)
  for (p, label) in ((b, $O_1$), (c, $O_2$)) {
    circle(p, radius: .045, fill: white)
    content(p, label, anchor: "south-west")
  }
  content((.12, .8), $xi=0$, anchor: "east")
  content((1.37, .7), $eta=0$, anchor: "north")
  content((2.29, 1.58), $zeta=0$, anchor: "north-west")
})

#let nodal-cubic() = cetz.canvas(length: 18mm, {
  import cetz.draw: *
  // y²=x²(x+1), parametrized by x=t²-1, y=t(t²-1).
  let p(t) = (t * t - 1, t * (t * t - 1))
  set-style(stroke: .6pt, content: (padding: 2pt))
  line((-1.3, -.39), (.65, .195))
  line((-1.3, .65), (.65, -.325))
  line(..range(401).map(i => p(-1.45 + i / 400 * 2.9)), stroke: 1pt)
  for (point, label) in ((p(0), $O_1$), (p(1), $O_2$)) {
    circle(point, radius: .04, fill: white)
    content(
      point,
      label,
      anchor: if point == p(0) { "east" } else { "south" },
      padding: if point == p(0) { 4pt } else { 8pt },
    )
  }
})

#let binodal-quartic() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  // (x²+y²-1)²=y²(x+3/2), a quartic with nodes (±1,0).
  // Solve the quadratic in y²; a projective change gives an asymmetric view.
  let map-point(x, y) = (x / (1 + .22 * y), y / (1 + .22 * y))
  set-style(stroke: .9pt, content: (padding: 2pt))
  for root in (-1, 1) {
    for sign in (-1, 1) {
      let segment = ()
      for i in range(1201) {
        let x = (1 - calc.sqrt(89)) / 8 + i / 1200 * calc.sqrt(89) / 4
        let disc = (x + 1.5) * (x + 1.5) - 4 * (x + 1.5) * (x * x - 1)
        if disc >= 0 {
          let yy = (x + 1.5 - 2 * (x * x - 1) + root * calc.sqrt(disc)) / 2
          if yy >= 0 {
            segment.push(map-point(x, sign * calc.sqrt(yy)))
          } else {
            if segment.len() > 1 { line(..segment) }
            segment = ()
          }
        } else {
          if segment.len() > 1 { line(..segment) }
          segment = ()
        }
      }
      if segment.len() > 1 { line(..segment) }
    }
  }
  for (x, label) in ((-1, $O_1$), (1, $O_2$)) {
    circle((x, 0), radius: .05, fill: white)
    content(
      (x, 0),
      label,
      anchor: if x < 0 { "east" } else { "west" },
      padding: 5pt,
    )
  }
})

#let triple-quartic(perturbed: false) = cetz.canvas(length: 28mm, {
  import cetz.draw: *
  // Rational quartic; at epsilon=0 three distinct parameter values map
  // to the origin, producing the ordinary triple point of the trifolium.
  let epsilon = if perturbed { 3 } else { 0 }
  let p(t) = {
    let c = calc.cos(t)
    let s = calc.sin(t)
    (
      c * c * (c * c - 3 * s * s) + epsilon * s * s * s * c,
      s * c * (c * c - 3 * s * s),
    )
  }
  set-style(stroke: .9pt, content: (padding: 2pt))
  line(..range(721).map(i => p(i / 720 * 180deg)))
  if not perturbed {
    circle((0, 0), radius: .025, fill: white)
    content((-.273, .101), $O_1$)
    let o2 = p(10deg)
    circle(o2, radius: .025, fill: white)
    content(o2, $O_2$, anchor: "south-west", padding: 4pt)
    let secant-slope = .08
    let secant(x) = (x, o2.at(1) + secant-slope * (x - o2.at(0)))
    line(secant(-.65), secant(.95), stroke: .45pt)
    line((-.15, .6), (.2, -.8), stroke: .45pt)
  }
})

#let space-on-quadric(kind: 3) = cetz.canvas(length: 15mm, {
  import cetz.draw: *
  let limit = 1.65
  let view(p) = (p.at(0), p.at(2) + .32 * p.at(1))
  let ruling(theta, t, sign) = (
    calc.cos(theta) - sign * t * calc.sin(theta),
    calc.sin(theta) + sign * t * calc.cos(theta),
    t,
  )
  set-style(stroke: (thickness: .35pt, paint: luma(118)))
  for sign in (-1, 1) {
    for i in range(16) {
      let theta = i / 16 * 360deg
      line(view(ruling(theta, -limit, sign)), view(ruling(theta, limit, sign)))
    }
  }
  for z in (-limit, limit) {
    let r = calc.sqrt(1 + z * z)
    line(
      ..range(161).map(i => view((
        r * calc.cos(i / 160 * 360deg),
        r * calc.sin(i / 160 * 360deg),
        z,
      ))),
      stroke: .7pt,
    )
  }
  // The graph t=m s on RP¹×RP¹ gives a curve of bidegree (m,1),
  // hence degree m+1, on X²+Y²-Z²=1. The genus - one case is a second
  // quadric section: X²+2Y²+Z²/2=11/5.
  let draw-curve(points) = {
    let segment = ()
    let previous = none
    for p in points {
      if calc.abs(p.at(2)) <= limit {
        let hidden = p.at(1) + .32 * p.at(2) > 0
        if previous != none and previous != hidden {
          segment.push(view(p))
          if segment.len() > 1 {
            line(..segment, stroke: (
              paint: black,
              thickness: 1.3pt,
              dash: if previous { "dashed" } else { "solid" },
            ))
          }
          segment = (view(p),)
        } else {
          segment.push(view(p))
        }
        previous = hidden
      } else {
        if segment.len() > 1 {
          line(..segment, stroke: (
            paint: black,
            thickness: 1.3pt,
            dash: if previous == true { "dashed" } else { "solid" },
          ))
        }
        segment = ()
        previous = none
      }
    }
    if segment.len() > 1 {
      line(..segment, stroke: (
        paint: black,
        thickness: 1.3pt,
        dash: if previous == true { "dashed" } else { "solid" },
      ))
    }
  }
  if kind == 4 {
    for sign in (-1, 1) {
      draw-curve(
        range(721).map(i => {
          let theta = i / 720 * 360deg
          let x = calc.sqrt(2.7 / 1.5) * calc.cos(theta)
          let y = calc.sqrt(2.7 / 2.5) * calc.sin(theta)
          (x, y, sign * calc.sqrt(x * x + y * y - 1))
        }),
      )
    }
  } else {
    let m = if kind == 3 { 2 } else { 3 }
    let segments = ()
    for i in range(1441) {
      let s = i / 1440 * 180deg
      let d = calc.cos((1 - m) * s)
      if calc.abs(d) > .00001 {
        segments.push((
          calc.cos((m + 1) * s) / d,
          calc.sin((m + 1) * s) / d,
          calc.sin((1 - m) * s) / d,
        ))
      } else {
        segments.push((0, 0, limit + 1))
      }
    }
    draw-curve(segments)
  }
})
