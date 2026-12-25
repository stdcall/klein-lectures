#import "@preview/cetz:0.5.2"

#let icosahedral-sphere() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  let tilt = .35
  let c = calc.sqrt(1 - tilt * tilt)
  let theta = 30deg
  let rot = 15deg
  let dot(a, b) = range(3).map(j => a.at(j) * b.at(j)).sum()
  let sub(a, b) = range(3).map(j => a.at(j) - b.at(j))
  let cross(a, b) = (
    a.at(1) * b.at(2) - a.at(2) * b.at(1),
    a.at(2) * b.at(0) - a.at(0) * b.at(2),
    a.at(0) * b.at(1) - a.at(1) * b.at(0),
  )
  let view = (c * calc.sin(theta), -c * calc.cos(theta), tilt)
  let proj(p) = {
    let x = calc.cos(theta) * p.at(0) + calc.sin(theta) * p.at(1)
    let y = (
      -tilt * calc.sin(theta) * p.at(0)
        + tilt * calc.cos(theta) * p.at(1)
        + c * p.at(2)
    )
    (
      calc.cos(rot) * x - calc.sin(rot) * y,
      calc.sin(rot) * x + calc.cos(rot) * y,
    )
  }
  // Inverse stereographic images of 0,∞ and ε^ν r±, with
  // r+=(sqrt(5)-1)/2, r-=-(sqrt(5)+1)/2, ν=0,…,4.
  let v = ((0, 0, -1), (0, 0, 1))
  for radius in ((calc.sqrt(5) - 1) / 2, -(calc.sqrt(5) + 1) / 2) {
    for k in range(5) {
      let a = 72deg * k
      let den = 1 + radius * radius
      v.push((
        2 * radius * calc.cos(a) / den,
        2 * radius * calc.sin(a) / den,
        (radius * radius - 1) / den,
      ))
    }
  }
  let edge2 = 2 - 2 / calc.sqrt(5)
  let adjacent(i, j) = (
    calc.abs(dot(sub(v.at(i), v.at(j)), sub(v.at(i), v.at(j))) - edge2)
      < .000001
  )
  let faces = ()
  for i in range(12) {
    for j in range(i + 1, 12) {
      for k in range(j + 1, 12) {
        if adjacent(i, j) and adjacent(j, k) and adjacent(k, i) {
          let n = cross(sub(v.at(j), v.at(i)), sub(v.at(k), v.at(i)))
          if dot(n, v.at(i)) < 0 { n = n.map(x => -x) }
          faces.push((verts: (i, j, k), visible: dot(n, view) > 0))
        }
      }
    }
  }
  line(
    proj((-1.9, -1.5, 0)),
    proj((1.9, -1.5, 0)),
    proj((1.9, 1.5, 0)),
    proj((-1.9, 1.5, 0)),
    close: true,
    stroke: .65pt,
  )
  content(proj((1.25, 1.3, 0)), text(size: 9pt)[$zeta$-плоскость])
  circle((0, 0), radius: 1, stroke: .65pt)
  for visible in (false, true) {
    for i in range(12) {
      for j in range(i + 1, 12) {
        if adjacent(i, j) {
          let front = faces.any(f => (
            f.visible and i in f.verts and j in f.verts
          ))
          if front == visible {
            line(proj(v.at(i)), proj(v.at(j)), stroke: if front {
              .75pt
            } else {
              (thickness: .55pt, dash: "dashed")
            })
          }
        }
      }
    }
  }
  // The equator is the intersection of the unit sphere and ζ-plane.
  let arc(start, end, hidden: false) = {
    let pts = range(101).map(j => {
      let a = start + (end - start) * j / 100
      proj((calc.cos(a), calc.sin(a), 0))
    })
    line(..pts, stroke: if hidden {
      (thickness: .7pt, dash: "dashed")
    } else {
      .9pt
    })
  }
  arc(-150deg, 30deg)
  arc(30deg, 210deg, hidden: true)
  for axis in ((1.65, 0, 0), (0, 1.65, 0)) {
    line(proj(axis.map(x => -x)), proj(axis), stroke: .6pt, mark: (
      end: ">",
      scale: .4,
    ))
  }
  line(proj((0, 0, -1.15)), proj((0, 0, 1.15)), stroke: (
    thickness: .55pt,
    dash: "dashed",
  ))
  for p in v { circle(proj(p), radius: .025, fill: white, stroke: .6pt) }
  for (p, label, off) in (
    (v.at(0), [$0$], (.15, -.11)),
    (v.at(1), [$infinity$], (0, .13)),
    ((1, 0, 0), [$1$], (.12, .08)),
    (v.at(2), [$epsilon + epsilon^4$], (.32, -.1)),
    (v.at(7), [$epsilon^2 + epsilon^3$], (-.32, .12)),
  ) {
    let q = proj(p)
    content((q.at(0) + off.at(0), q.at(1) + off.at(1)), text(size: 9pt, label))
  }
})
