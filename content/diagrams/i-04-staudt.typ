#import "@preview/cetz:0.5.2"

// 0, 1/2, 1, 2 lie on one affine scale. MN is parallel to the base;
// OM || 1N and M1 || N2. The second picture is its projective image.
#let staudt-net(projective: false) = cetz.canvas(length: 13mm, {
  import cetz.draw: *
  let m = (.65, 1.8)
  let n = (1.65, 1.8)
  let map(p) = if projective {
    let den = 1 + .35 * p.at(0) + .35 * p.at(1)
    (1.5 * p.at(0) / den, 1.5 * p.at(1) / den)
  } else {
    p
  }
  let ideal = (1.5 / .35, 0)
  set-style(stroke: .55pt, content: (padding: 1.5pt))
  let segments = (
    ((-.2, 0), (3.2, 0)),
    ((.1, 1.8), (3.2, 1.8)),
    ((0, 0), (.72, 1.994)),
    (m, (1, 0)),
    ((1, 0), (1.72, 1.994)),
    (n, (2, 0)),
    ((.5, 0), n),
  )
  for (a, b) in segments { line(map(a), map(b)) }
  line(map((0, 0)), map(n), stroke: (dash: "dashed"))
  if projective {
    // Both horizontal lines terminate at their common ideal point.
    line(map((-.2, 0)), ideal)
    line(map((.1, 1.8)), ideal)
    // The parallel rays OM and 1N meet at the transformed ideal point.
    let vanishing = (
      1.5 * m.at(0) / (.35 * m.at(0) + .35 * m.at(1)),
      1.5 * m.at(1) / (.35 * m.at(0) + .35 * m.at(1)),
    )
    line(map((0, 0)), vanishing, ideal)
    line(map((1, 0)), vanishing)
    circle(ideal, radius: .045, fill: white)
    content(ideal, $infinity$, anchor: "north")
  } else {
    content((3.1, 0), $infinity$, anchor: "north")
  }
  for (x, label) in ((0, $0$), (.5, $1/2$), (1, $1$), (2, $2$)) {
    circle(map((x, 0)), radius: .045, fill: white)
    content(map((x, 0)), label, anchor: "north")
  }
  for (p, label) in ((m, $M$), (n, $N$)) {
    circle(map(p), radius: .045, fill: white)
    content(map(p), label, anchor: "south")
  }
})

#let affine-net() = staudt-net()
#let projective-net() = staudt-net(projective: true)
