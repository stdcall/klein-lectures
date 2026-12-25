#import "@preview/cetz:0.5.2"
#let words = (
  "",
  "0",
  "01",
  "012",
  "0121",
  "01210",
  "01212",
  "012102",
  "012121",
  "0121021",
  "0121210",
  "0121212",
  "01210210",
  "01210212",
  "01212102",
  "012102102",
  "012102121",
  "012121021",
  "0121021212",
  "0121210212",
  "01210212121",
  "01212102121",
  "012102121210",
  "012121021210",
)

#let level-seven-strip() = cetz.canvas(length: 64mm, {
  import cetz.draw: *
  let dot(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1)
  let sub(a, b) = (a.at(0) - b.at(0), a.at(1) - b.at(1))
  let reflect(p, a, b) = {
    let det = a.at(0) * b.at(1) - a.at(1) * b.at(0)
    if calc.abs(det) < .000000001 {
      let d = if dot(a, a) > .000000001 { a } else { b }
      let t = 2 * dot(p, d) / dot(d, d)
      (t * d.at(0) - p.at(0), t * d.at(1) - p.at(1))
    } else {
      let da = (dot(a, a) + 1) / 2
      let db = (dot(b, b) + 1) / 2
      let c = (
        (da * b.at(1) - db * a.at(1)) / det,
        (a.at(0) * db - b.at(0) * da) / det,
      )
      let d = sub(p, c)
      let t = (dot(c, c) - 1) / dot(d, d)
      (c.at(0) + t * d.at(0), c.at(1) + t * d.at(1))
    }
  }
  let upper(p) = {
    let den = (1 - p.at(0)) * (1 - p.at(0)) + p.at(1) * p.at(1)
    if den < .000000000001 {
      none
    } else {
      (-2 * p.at(1) / den, (1 - dot(p, p)) / den)
    }
  }
  let h = 1.15
  let curve(a, b) = {
    if a == none {
      ((b.at(0), h), b)
    } else if b == none {
      (a, (a.at(0), h))
    } else if calc.abs(a.at(0) - b.at(0)) < .000000001 {
      (a, b)
    } else {
      let cx = (dot(a, a) - dot(b, b)) / (2 * (a.at(0) - b.at(0)))
      let r = calc.sqrt((a.at(0) - cx) * (a.at(0) - cx) + a.at(1) * a.at(1))
      let start = calc.atan2(a.at(0) - cx, calc.max(0, a.at(1)))
      let end = calc.atan2(b.at(0) - cx, calc.max(0, b.at(1)))
      range(65).map(k => {
        let t = start + (end - start) * k / 64
        (cx + r * calc.cos(t), r * calc.sin(t))
      })
    }
  }
  let hatch(poly, direction) = {
    let e = (calc.cos(direction), calc.sin(direction))
    let f = (-e.at(1), e.at(0))
    let t = poly.map(p => (dot(p, e), dot(p, f)))
    let lo = calc.min(..t.map(p => p.at(1)))
    let hi = calc.max(..t.map(p => p.at(1)))
    let count = calc.max(5, calc.min(60, calc.ceil((hi - lo) * 170)))
    for k in range(1, count) {
      let y = lo + (hi - lo) * k / count
      let xs = ()
      for j in range(t.len()) {
        let a = t.at(j)
        let b = t.at(calc.rem(j + 1, t.len()))
        if (
          a.at(1) != b.at(1)
            and y >= calc.min(a.at(1), b.at(1))
            and y < calc.max(a.at(1), b.at(1))
        ) {
          xs.push(
            a.at(0) + (y - a.at(1)) * (b.at(0) - a.at(0)) / (b.at(1) - a.at(1)),
          )
        }
      }
      xs = xs.sorted()
      for j in range(0, xs.len() - 1, step: 2) {
        let x1 = xs.at(j)
        let x2 = xs.at(j + 1)
        line(
          (e.at(0) * x1 + f.at(0) * y, e.at(1) * x1 + f.at(1) * y),
          (e.at(0) * x2 + f.at(0) * y, e.at(1) * x2 + f.at(1) * y),
          stroke: .3pt,
        )
      }
    }
  }
  // Cayley images of ∞, i and exp(iπ/3), with vertex types a,b,c.
  let base = ((1, 0), (0, 0), (0, calc.sqrt(3) - 2))
  let triangles = words.map(word => {
    let v = base
    for s in word.clusters() {
      let i = int(s)
      let a = v.at(calc.rem(i + 1, 3))
      let b = v.at(calc.rem(i + 2, 3))
      v = v.map(p => reflect(p, a, b))
    }
    (verts: v.map(upper), shade: calc.rem(word.len(), 2) == 1)
  })
  for tri in triangles {
    let v = tri.verts
    let arcs = range(3).map(j => curve(v.at(j), v.at(calc.rem(j + 1, 3))))
    if tri.shade {
      let a = v.at(1)
      let b = v.at(2)
      let direction = calc.atan2(b.at(0) - a.at(0), b.at(1) - a.at(1))
      hatch(arcs.fold((), (acc, pts) => acc + pts), direction)
    }
    for pts in arcs { line(..pts, stroke: .55pt) }
  }
  line((-.015, 0), (.535, 0), stroke: .65pt)
  line(
    (0, h + .01),
    (0, h + .035),
    (.24, h + .035),
    (.25, h + .05),
    (.26, h + .035),
    (.5, h + .035),
    (.5, h + .01),
    stroke: .5pt,
  )
  content((.25, h + .08), [$a$])
  let seen = ()
  for tri in triangles {
    for j in range(3) {
      let p = tri.verts.at(j)
      if (
        p != none
          and p.at(1) < .3
          and not seen.any(q => dot(sub(p, q), sub(p, q)) < .0000000001)
      ) {
        seen.push(p)
        let label = ([$a$], [$b$], [$c$]).at(j)
        content((p.at(0) + .008, p.at(1) + .012), box(
          fill: white,
          inset: .1pt,
          text(size: 5pt, label),
        ))
      }
    }
  }
  for (x, label) in (
    (0, [$0$]),
    (2 / 7, [$2/7$]),
    (1 / 3, [$1/3$]),
    (3 / 7, [$3/7$]),
    (.5, [$1/2$]),
  ) {
    content((x, -.045), text(size: 8pt, label))
  }
})
