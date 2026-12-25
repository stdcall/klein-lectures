#import "@preview/cetz:0.5.2"

// Квартика — пересечение сферы и эллиптического цилиндра, показанное
// в аффинных координатах. Из центра на самой кривой получается кубика.
#let projection-figure() = cetz.canvas(length: 16.8mm, {
  import cetz.draw: *
  let world((u, v, s)) = (
    u - .53 * s - .10 * v,
    .75 * u + .29 * v - .13 * s,
    2.4 + s - .4 * v,
  )
  let view((x, y, z)) = (x + .24 * y + .02 * z, .63 * y + .7 * z)
  let point(t, sign) = {
    let u = .27 * calc.cos(t)
    let v = .77 * calc.sin(t)
    (u, v, sign * calc.sqrt(1 - u * u - v * v))
  }
  let o1 = world(point(45deg, 1))
  let o2 = (-.17, -.24, 5)
  let project(p, o) = {
    let k = o.at(2) / (o.at(2) - p.at(2))
    (o.at(0) + k * (p.at(0) - o.at(0)), o.at(1) + k * (p.at(1) - o.at(1)), 0)
  }
  let w = 2.72
  let h = 1.18
  let radius(p) = calc.max(calc.abs(p.at(0)) / w, calc.abs(p.at(1)) / h)
  let trim(a, b) = {
    let (a, b) = (a, b)
    for _ in range(12) {
      let m = a.zip(b).map(((x, y)) => (x + y) / 2)
      if radius(m) <= 1 { a = m } else { b = m }
    }
    a
  }
  set-style(stroke: .72pt, content: (padding: 2pt))
  let nw = view((-w, h, 0))
  let sw = view((-w, -h, 0))
  let se = view((w, -h, 0))
  line(nw, sw, se, view((w, h, 0)), close: true)
  content(nw, $E_"I"=E_"II"$, anchor: "north-west")

  // Строки матрицы проекции задают контур эллипсоида и направление взгляда.
  let centre = view(world((0, 0, 0)))
  let basis = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
  let (a, b) = array.zip(..basis.map(e => view(world(e))
    .zip(centre)
    .map(
      ((x, c)) => x - c,
    )))
  let dot(a, b) = a.zip(b).map(((x, y)) => x * y).sum()
  let eye = range(3).map(i => {
    let j = calc.rem(i + 1, 3)
    let k = calc.rem(i + 2, 3)
    a.at(j) * b.at(k) - a.at(k) * b.at(j)
  })
  let rx = calc.sqrt(dot(a, a))
  let skew = dot(a, b) / rx
  let ry = calc.sqrt(dot(b, b) - skew * skew)
  let angles = range(361).map(n => n * 1deg)
  line(
    ..angles.map(t => (
      centre.first() + rx * calc.cos(t),
      centre.last() + skew * calc.cos(t) + ry * calc.sin(t),
    )),
    close: true,
  )

  for sign in (-1, 1) {
    let ring = angles.map(t => point(t, sign))
    for (o, style) in ((o1, (dash: "dashed")), (o2, (:))) {
      let segment = ()
      let previous = none
      for p in ring.map(world) {
        if calc.abs(p.at(2) - o.at(2)) < .00001 { continue }
        let q = project(p, o)
        if radius(q) <= 1 {
          if segment.len() == 0 and previous != none {
            segment.push(view(trim(q, previous)))
          }
          segment.push(view(q))
        } else if segment.len() > 0 {
          segment.push(view(trim(previous, q)))
          line(..segment, stroke: style)
          segment = ()
        }
        previous = q
      }
      if segment.len() > 1 { line(..segment, stroke: style) }
    }
    let arc = ()
    let front = dot(eye, ring.first()) >= 0
    for p in ring {
      arc.push(view(world(p)))
      let visible = dot(eye, p) >= 0
      if front != visible or p == ring.last() and arc.len() > 1 {
        line(..arc, stroke: if front { .95pt } else { (dash: "dashed") })
        front = visible
        arc = (arc.last(),)
      }
    }
  }

  for (o, label, side) in (
    (o1, $O_"I"$, "south-east"),
    (o2, $O_"II"$, "south-west"),
  ) {
    let (x, y) = view(o)
    for dx in (-.052, .052) {
      line((x - dx, y + .085), (x + dx, y - .085), mark: (end: ">"))
    }
    circle((x, y), radius: .037, fill: white)
    content((x, y), label, anchor: side, padding: if o == o1 {
      11pt
    } else {
      5pt
    })
  }
  content(view((.38 - w, .41 - h, 0)), $C_3$, anchor: "south")
  content(view((-.45, -h, 0)), $C_4$, anchor: "south")
  content(view((1.04, -.11, 0)), $C_4$, anchor: "north")
  content(se, $C_3$, anchor: "south-east", padding: 6pt)
})
