#import "@preview/cetz:0.5.2"

// A genuine sextic of class three: the projective dual of the smooth
// Hesse cubic X³+Y³+Z³−30XYZ=0. Its gradient gives tangent coordinates.
// X,Y,Z = 1+r cos(t−2jπ/3). The cubic equation in r is solved by bisection.
#let hesse-dual(t, r: none) = {
  let xyz = range(3).map(j => {
    let c = calc.cos(t - j * 120deg)
    if r == none { c } else { 1 + r * c }
  })
  let x = xyz.at(0)
  let y = xyz.at(1)
  let z = xyz.at(2)
  let a = x * x - 10 * y * z
  let b = y * y - 10 * x * z
  let c = z * z - 10 * x * y
  let sum = a + b + c
  // Rotate by a right angle, so the upper cusp lies on the vertical ray.
  (-calc.sqrt(3) * (b - c) / sum, (2 * a - b - c) / sum)
}

#let radius(t, outer: true) = {
  let a = -6.75 * calc.cos(3 * t)
  let f(r) = a * r * r * r + 27 * r * r - 27
  let lo = if outer { 0 } else { -18 / a }
  let hi = if outer { 2 } else { -54 / a }
  for _ in range(45) {
    let mid = (lo + hi) / 2
    if (f(mid) > 0) == outer { hi = mid } else { lo = mid }
  }
  (lo + hi) / 2
}

#let curved-arrow(cx, cy, radius: .12, reverse: false) = {
  import cetz.draw: *
  let start = 180deg
  let sweep = if reverse { 180deg } else { -180deg }
  let points = range(25).map(i => {
    let t = start + i * sweep / 24
    (cx + radius * calc.cos(t), cy + radius * calc.sin(t))
  })
  line(..points, stroke: .5pt, mark: (end: ">", scale: .4))
}

#let turn-mark(reverse: false) = box(baseline: 40%, cetz.canvas(length: 7mm, {
  curved-arrow(0, 0, radius: .35, reverse: reverse)
}))

#let dual-cubic(tangents: false) = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  set-style(stroke: .85pt, content: (padding: 1.5pt))
  let oval = range(361).map(i => {
    let t = i * 1deg
    hesse-dual(t, r: radius(t))
  })
  line(..oval)
  for j in range(3) {
    let points = range(121).map(i => {
      let t = j * 120deg - 30deg + i * .5deg
      if i == 0 or i == 120 {
        hesse-dual(t)
      } else {
        hesse-dual(t, r: radius(t, outer: false))
      }
    })
    line(..points)
  }
  if tangents {
    let ray(t, r) = (r * calc.cos(t), r * calc.sin(t))
    set-style(stroke: .5pt)
    for (t, label) in ((90deg, $C$), (210deg, $A$), (330deg, $B$)) {
      line(ray(t, -2.8), ray(t, 2.8))
      // Conjugate flex pairs of the Hesse cubic lie on X=0, Y=0, Z=0.
      // Their dual intersections are C=(0,2), A/B=(±√3,−1).
      let p = ray(t, 2)
      circle(p, radius: .045, fill: white)
      let label-p = if t == 90deg {
        (p.at(0) + .18, p.at(1))
      } else if t == 210deg {
        (p.at(0) + .18, p.at(1) - .18)
      } else {
        (p.at(0) - .18, p.at(1) - .18)
      }
      content(label-p, label, anchor: if t == 330deg { "east" } else { "west" })
      curved-arrow(p.at(0), p.at(1) + .1)
      curved-arrow(p.at(0), p.at(1) - .1, reverse: true)
      let normal = (-calc.sin(t), calc.cos(t))
      for side in (-1, 1) {
        let a = ray(t, -.65)
        let b = ray(t, -1.25)
        let off = (side * .065 * normal.at(0), side * .065 * normal.at(1))
        let from = (a.at(0) + off.at(0), a.at(1) + off.at(1))
        let to = (b.at(0) + off.at(0), b.at(1) + off.at(1))
        line(from, to, mark: if side == 1 { (end: ">") } else { (start: ">") })
      }
    }
    circle((0, 0), radius: .045, fill: white)
    content((0, 0), $M$, anchor: "east")
  }
})
