#import "@preview/cetz:0.5.2"

// Homogeneous join and meet are the same cross product.
#let cross(a, b) = (
  a.at(1) * b.at(2) - a.at(2) * b.at(1),
  a.at(2) * b.at(0) - a.at(0) * b.at(2),
  a.at(0) * b.at(1) - a.at(1) * b.at(0),
)
#let point(x, y) = (x, y, 1)
#let xy(a) = (a.at(0) / a.at(2), a.at(1) / a.at(2))
#let mix(a, b, t) = (
  a.at(0) + t * (b.at(0) - a.at(0)),
  a.at(1) + t * (b.at(1) - a.at(1)),
)

// A and B intersect at g=(-1,0) on the unit conic. The projection
// centre b is derived from two exact correspondences, not guessed.
#let maclaurin-conic() = cetz.canvas(length: 14mm, {
  import cetz.draw: *
  set-style(stroke: .6pt)
  let spin(p) = {
    let v = xy(p)
    (v.at(1), -v.at(0))
  }
  let a = point(0, -1)
  let c = point(1, 0)
  let aa = (-3, -1, -3)
  let bb = (3, -1, 3)
  let xs = (point(.8, .6), point(0, 1))
  let ps = xs.map(x => cross(cross(x, a), aa))
  let qs = xs.map(x => cross(cross(x, c), bb))
  let b = cross(cross(ps.at(0), qs.at(0)), cross(ps.at(1), qs.at(1)))
  circle((0, 0), radius: 1, stroke: 1.1pt)
  for (l, label) in ((aa, [$A$]), (bb, [$B$])) {
    let p = spin(cross(l, (0, 1, -3.35)))
    let q = spin(cross(l, (0, 1, 3.35)))
    line(p, q, stroke: 1pt)
    content((p.at(0) + .18, p.at(1)), label)
    content((q.at(0) - .18, q.at(1)), label)
  }
  for i in range(2) {
    let x = spin(xs.at(i))
    let p = spin(ps.at(i))
    let q = spin(qs.at(i))
    line(x, spin(a), p, spin(b), q, spin(c), x)
    circle(x, radius: .035, fill: white)
    content((x.at(0) + .21, x.at(1) - .15), if i == 0 {
      [$x_1$]
    } else {
      [$x_2$]
    })
  }
  for (p, label, off) in (
    (a, [$a$], (-.17, -.16)),
    (b, [$b$], (.0, .21)),
    (c, [$c$], (0, -.18)),
  ) {
    let v = spin(p)
    circle(v, radius: .035, fill: white)
    content((v.at(0) + off.at(0), v.at(1) + off.at(1)), label)
  }
})

// Two complete cubic chains. A,B,C and a,b,c,d are fixed. D is the
// join of S1,S2, ensuring closure x-a-A-b-B-x-C-c-D-d-x exactly.
#let grassmann-cubic() = cetz.canvas(length: 14mm, {
  import cetz.draw: *
  set-style(stroke: .6pt)
  let a = point(0, .7)
  let b = point(-2, -.4)
  let c = point(0, -1.7)
  let d = point(1, -.4)
  let xs = (point(1.2, .2), point(.9, 1.8))
  let aa = (.2, -1, 1.2)
  let bb = (2.3, -1, 2.3)
  let cc = (0, 1, .9)
  let ps = xs.map(x => cross(cross(x, a), aa))
  let qs = ps.map(p => cross(cross(p, b), bb))
  let rs = range(2).map(i => cross(cross(xs.at(i), qs.at(i)), cc))
  let ss = range(2).map(i => cross(cross(c, rs.at(i)), cross(d, xs.at(i))))
  let dd = cross(ss.at(0), ss.at(1))
  for (l, label) in ((aa, [$A$]), (bb, [$B$]), (cc, [$C$]), (dd, [$D$])) {
    if calc.abs(l.at(0)) > .4 {
      let p = xy(cross(l, (0, 1, -2.5)))
      let q = xy(cross(l, (0, 1, 2.4)))
      line(p, q, stroke: 1pt)
      content((p.at(0), p.at(1) + .2), label)
      content((q.at(0), q.at(1) - .2), label)
    } else {
      let y(t) = -(l.at(0) * t + l.at(2)) / l.at(1)
      line((-2.8, y(-2.8)), (2.8, y(2.8)), stroke: 1pt)
      content((-3, y(-3)), label)
      content((3, y(3)), label)
    }
  }
  for i in range(2) {
    let x = xy(xs.at(i))
    let p = xy(ps.at(i))
    let q = xy(qs.at(i))
    let r = xy(rs.at(i))
    let s = xy(ss.at(i))
    line(x, xy(a), p, xy(b), q, x, r, xy(c), s, xy(d), x, stroke: if i == 0 {
      .6pt
    } else {
      (paint: black, thickness: .6pt, dash: "dash-dotted")
    })
    circle(x, radius: .055, fill: white)
    content((x.at(0) + .29, x.at(1)), if i == 0 { [$x_1$] } else { [$x_2$] })
  }
  for (p, label, off) in (
    (a, [$a$], (.08, -.24)),
    (b, [$b$], (-.22, 0)),
    (c, [$c$], (0, -.22)),
    (d, [$d$], (.25, 0)),
  ) {
    let v = xy(p)
    circle(v, radius: .055, fill: white)
    content((v.at(0) + off.at(0), v.at(1) + off.at(1)), label)
  }
})
