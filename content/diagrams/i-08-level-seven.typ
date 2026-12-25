#import "@preview/cetz:0.5.2"

#let words = (
  "",
  "0",
  "1",
  "2",
  "01",
  "02",
  "10",
  "12",
  "21",
  "010",
  "012",
  "021",
  "102",
  "121",
  "210",
  "212",
  "0102",
  "0121",
  "0210",
  "0212",
  "1021",
  "1210",
  "1212",
  "2102",
  "2121",
  "01021",
  "01210",
  "01212",
  "02102",
  "02121",
  "10210",
  "10212",
  "12102",
  "12121",
  "21021",
  "21210",
  "21212",
  "010210",
  "010212",
  "012102",
  "012121",
  "021021",
  "021210",
  "021212",
  "102102",
  "102121",
  "121021",
  "121210",
  "121212",
  "210210",
  "210212",
  "212102",
  "212121",
  "0102102",
  "0102121",
  "0121021",
  "0121210",
  "0121212",
  "0210210",
  "0210212",
  "0212102",
  "0212121",
  "1021021",
  "1021210",
  "1021212",
  "1210210",
  "1210212",
  "1212102",
  "1212121",
  "2102102",
  "2102121",
  "2121021",
  "2121210",
  "01021021",
  "01021210",
  "01021212",
  "01210210",
  "01210212",
  "01212102",
  "01212121",
  "02102102",
  "02102121",
  "02121021",
  "02121210",
  "10210210",
  "10210212",
  "10212102",
  "10212121",
  "12102102",
  "12102121",
  "12121021",
  "12121210",
  "21021021",
  "21021210",
  "21021212",
  "21210210",
  "21210212",
  "010210210",
  "010210212",
  "010212102",
  "010212121",
  "012102102",
  "012102121",
  "012121021",
  "012121210",
  "021021021",
  "021021210",
  "021021212",
  "021210210",
  "021210212",
  "102102102",
  "102102121",
  "102121021",
  "102121210",
  "121021021",
  "121021210",
  "121021212",
  "121210210",
  "121210212",
  "210210210",
  "210210212",
  "210212102",
  "210212121",
  "212102102",
  "212102121",
  "0102102102",
  "0102102121",
  "0102121021",
  "0102121210",
  "0121021212",
  "0121210210",
  "0121210212",
  "0210210210",
  "0210210212",
  "0210212102",
  "0210212121",
  "0212102102",
  "0212102121",
  "1021021021",
  "1021021210",
  "1021021212",
  "1021210210",
  "1021210212",
  "1210210210",
  "1210210212",
  "1210212102",
  "1210212121",
  "1212102102",
  "1212102121",
  "2102102102",
  "2102102121",
  "2102121021",
  "2102121210",
  "2121021021",
  "2121021210",
  "2121021212",
  "01021021212",
  "01021210210",
  "01021210212",
  "01210212121",
  "01212102102",
  "01212102121",
  "02102102102",
  "02102102121",
  "02102121021",
  "02102121210",
  "02121021212",
  "10210210210",
  "10210210212",
  "10210212102",
  "10210212121",
  "10212102102",
  "10212102121",
  "12102102102",
  "12102102121",
  "12102121021",
  "12102121210",
  "12121021021",
  "12121021210",
  "12121021212",
  "21021021021",
  "21021021210",
  "21021021212",
  "21021210210",
  "21021210212",
  "21210210210",
  "21210210212",
  "21210212102",
  "21210212121",
  "010210212121",
  "010212102102",
  "010212102121",
  "012102121210",
  "012121021021",
  "012121021210",
  "021021021212",
  "021021210210",
  "021021210212",
  "021210212121",
  "102102102102",
  "102102102121",
  "102102121021",
  "102102121210",
  "102121021212",
  "121021021021",
  "121021021210",
  "121021021212",
  "121021210210",
  "121021210212",
  "121210210210",
  "121210210212",
  "121210212102",
  "121210212121",
  "210210210210",
  "210210210212",
  "210210212102",
  "210210212121",
  "210212102102",
  "210212102121",
  "212102102102",
  "212102102121",
  "212102121021",
  "212102121210",
  "0102102121210",
  "0102121021021",
  "0102121021210",
  "0121210210210",
  "0210210212121",
  "0210212102102",
  "0210212102121",
  "0212102121210",
  "1021021021212",
  "1021021210210",
  "1021021210212",
  "1021210212121",
  "1210210210210",
  "1210210210212",
  "1210210212102",
  "1210210212121",
  "1210212102102",
  "1210212102121",
  "1212102102102",
  "1212102102121",
  "1212102121021",
  "1212102121210",
  "2102102102102",
  "2102102102121",
  "2102102121021",
  "2102102121210",
  "2102121021212",
  "2121021021021",
  "2121021021210",
  "2121021021212",
  "2121021210210",
  "2121021210212",
  "01021210210210",
  "02102102121210",
  "02102121021021",
  "02102121021210",
  "10210210212121",
  "10210212102102",
  "10210212102121",
  "10212102121210",
  "12102102102102",
  "12102102102121",
  "12102102121021",
  "12102102121210",
  "12102121021212",
  "12121021021021",
  "12121021021210",
  "12121021021212",
  "12121021210210",
  "12121021210212",
  "21021021021212",
  "21021021210210",
  "21021021210212",
  "21021210212121",
  "21210210210210",
  "21210210210212",
  "21210210212102",
  "21210212102102",
  "21210212102121",
  "021021210210210",
  "102102102121210",
  "102102121021021",
  "102102121021210",
  "121021021021212",
  "121021021210210",
  "121021021210212",
  "121021210212121",
  "121210210210210",
  "121210210210212",
  "121210210212102",
  "121210212102102",
  "121210212102121",
  "210210210212121",
  "210210212102102",
  "210210212102121",
  "210212102121210",
  "212102102102102",
  "212102102102121",
  "212102102121021",
  "212102121021212",
  "1021021210210210",
  "1210210210212121",
  "1210210212102102",
  "1210210212102121",
  "1210212102121210",
  "1212102102102102",
  "1212102102102121",
  "1212102102121021",
  "1212102121021212",
  "2102102102121210",
  "2102102121021021",
  "2102102121021210",
  "2121021021021212",
  "2121021021210212",
  "2121021210212121",
  "12102102102121210",
  "12102102121021021",
  "12102102121021210",
  "12121021021021212",
  "12121021021210212",
  "12121021210212121",
  "21021021210210210",
  "21210210210212121",
  "21210210212102121",
  "21210212102121210",
  "121021021210210210",
  "121210210210212121",
  "121210210212102121",
  "121210212102121210",
  "212102102102121210",
  "212102102121021210",
  "1212102102102121210",
  "1212102102121021210",
)

#let klein-fourteen-gon() = cetz.canvas(length: 49mm, {
  import cetz.draw: *
  let dot(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1)
  let sub(a, b) = (a.at(0) - b.at(0), a.at(1) - b.at(1))
  let mix(a, b, t) = (
    a.at(0) + t * (b.at(0) - a.at(0)),
    a.at(1) + t * (b.at(1) - a.at(1)),
  )
  let norm(a) = calc.sqrt(dot(a, a))
  let rotate(p, a) = (
    p.at(0) * calc.cos(a) - p.at(1) * calc.sin(a),
    p.at(0) * calc.sin(a) + p.at(1) * calc.cos(a),
  )
  let center(a, b) = {
    let det = a.at(0) * b.at(1) - a.at(1) * b.at(0)
    if calc.abs(det) < .000000001 {
      none
    } else {
      let da = (dot(a, a) + 1) / 2
      let db = (dot(b, b) + 1) / 2
      ((da * b.at(1) - db * a.at(1)) / det, (a.at(0) * db - b.at(0) * da) / det)
    }
  }
  let reflect(p, a, b) = {
    let c = center(a, b)
    if c == none {
      let d = if norm(a) > .000000001 { a } else { b }
      let t = 2 * dot(p, d) / dot(d, d)
      (t * d.at(0) - p.at(0), t * d.at(1) - p.at(1))
    } else {
      let d = sub(p, c)
      let t = (dot(c, c) - 1) / dot(d, d)
      (c.at(0) + t * d.at(0), c.at(1) + t * d.at(1))
    }
  }
  let curve(a, b) = {
    let c = center(a, b)
    if c == none {
      range(17).map(k => mix(a, b, k / 16))
    } else {
      let r = calc.sqrt(dot(c, c) - 1)
      let start = calc.atan2(a.at(0) - c.at(0), a.at(1) - c.at(1))
      let end = calc.atan2(b.at(0) - c.at(0), b.at(1) - c.at(1))
      let delta = end - start
      if delta > 180deg { delta -= 360deg }
      if delta < -180deg { delta += 360deg }
      range(17).map(k => {
        let t = start + delta * k / 16
        (c.at(0) + r * calc.cos(t), c.at(1) + r * calc.sin(t))
      })
    }
  }
  // Clip a straight hatch/arc segment to a circular vertex neighbourhood.
  let segment(a, b, shift, scale, clip, stroke: .3pt) = {
    let lo = 0
    let hi = 1
    let d = sub(b, a)
    let aa = dot(d, d)
    if clip != none and aa > .000000000001 {
      let bb = 2 * dot(a, d)
      let cc = dot(a, a) - clip * clip
      let disc = bb * bb - 4 * aa * cc
      if disc < 0 {
        hi = -1
      } else {
        lo = calc.max(lo, (-bb - calc.sqrt(disc)) / (2 * aa))
        hi = calc.min(hi, (-bb + calc.sqrt(disc)) / (2 * aa))
      }
    }
    if lo < hi and aa > .000000000001 {
      let p = mix(a, b, lo)
      let q = mix(a, b, hi)
      line(
        (shift.at(0) + scale * p.at(0), shift.at(1) + scale * p.at(1)),
        (shift.at(0) + scale * q.at(0), shift.at(1) + scale * q.at(1)),
        stroke: stroke,
      )
    }
  }
  let hatch(poly, direction, shift, scale, clip) = {
    let e = (calc.cos(direction), calc.sin(direction))
    let f = (-e.at(1), e.at(0))
    let t = poly.map(p => (dot(p, e), dot(p, f)))
    let lo = calc.min(..t.map(p => p.at(1)))
    let hi = calc.max(..t.map(p => p.at(1)))
    let count = calc.max(4, calc.min(13, calc.ceil((hi - lo) * scale * 100)))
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
        segment(
          (e.at(0) * x1 + f.at(0) * y, e.at(1) * x1 + f.at(1) * y),
          (e.at(0) * x2 + f.at(0) * y, e.at(1) * x2 + f.at(1) * y),
          shift,
          scale,
          clip,
          stroke: .25pt,
        )
      }
    }
  }
  // Right triangle (π/7,π/2,π/3) in the Poincaré disk. The reflection
  // words above select exactly the 336 chambers inside the regular
  // 14-gon of interior angle 2π/7; every coordinate is recomputed here.
  let ca = calc.cos(180deg / 3) / calc.sin(180deg / 7)
  let cb = (
    calc.cos(180deg / 7)
      * calc.cos(180deg / 3)
      / (calc.sin(180deg / 7) * calc.sin(180deg / 3))
  )
  let rb = calc.sqrt((ca - 1) / (ca + 1))
  let rc = calc.sqrt((cb - 1) / (cb + 1))
  let base = (
    (0, 0),
    (rb, 0),
    (rc * calc.cos(180deg / 7), rc * calc.sin(180deg / 7)),
  )
  let triangles = words.map(word => {
    let v = base
    for s in word.clusters() {
      let i = int(s)
      let a = v.at(calc.rem(i + 1, 3))
      let b = v.at(calc.rem(i + 2, 3))
      v = v.map(p => reflect(p, a, b))
    }
    (
      verts: v.map(p => rotate(p, 180deg / 14)),
      shade: calc.rem(word.len(), 2) == 1,
    )
  })
  for (shift, scale, clip) in (
    ((0, 0), 1, none),
    ((.49, -1.36), .31 / .45, .45),
  ) {
    for tri in triangles {
      let v = tri.verts
      if clip == none or calc.min(..v.map(norm)) < .65 {
        let arcs = range(3).map(j => curve(v.at(j), v.at(calc.rem(j + 1, 3))))
        if tri.shade {
          let d = sub(v.at(1), v.at(0))
          hatch(
            arcs.fold((), (acc, pts) => acc + pts),
            calc.atan2(d.at(0), d.at(1)),
            shift,
            scale,
            clip,
          )
        }
        for pts in arcs {
          for j in range(pts.len() - 1) {
            segment(pts.at(j), pts.at(j + 1), shift, scale, clip)
          }
        }
      }
    }
  }
  let ch = (
    calc.cos(180deg / 14)
      * calc.cos(180deg / 7)
      / (calc.sin(180deg / 14) * calc.sin(180deg / 7))
  )
  let r = calc.sqrt((ch - 1) / (ch + 1))
  let verts = range(14).map(j => {
    let a = 270deg + 360deg * j / 14
    (r * calc.cos(a), r * calc.sin(a))
  })
  for j in range(14) {
    line(..curve(verts.at(j), verts.at(calc.rem(j + 1, 14))), stroke: .8pt)
    let a = 270deg + 360deg * (j + .5) / 14
    content(((r + .08) * calc.cos(a), (r + .08) * calc.sin(a)), text(
      size: 8pt,
    )[#(j + 1)])
  }
  // Midpoints of paired sides 4 and 13 are identified: this path closes.
  let side-mid(j) = curve(verts.at(j - 1), verts.at(calc.rem(j, 14))).at(8)
  line(..curve(side-mid(4), side-mid(13)), stroke: (
    thickness: .65pt,
    dash: "dashed",
  ))
  // Vertex link of the second gluing class, shown at a smaller radius.
  let left = (-.49, -1.36)
  let rad = .31
  for j in range(14) {
    let a = 90deg - 360deg * j / 14
    let b = 90deg - 360deg * (j + 1) / 14
    let pts = range(17).map(k => {
      let t = a + (b - a) * k / 16
      (rad * calc.cos(t), rad * calc.sin(t))
    })
    if calc.rem(j, 2) == 1 { hatch(((0, 0),) + pts, 90deg, left, 1, none) }
    line(
      left,
      (left.at(0) + pts.first().at(0), left.at(1) + pts.first().at(1)),
      stroke: .55pt,
    )
  }
  for x in (-.49, .49) { circle((x, -1.36), radius: rad, stroke: .8pt) }
  // Cycles follow reverse-oriented side identifications listed in caption.
  let links = (
    (
      x: -.49,
      labels: (5, 6, 1, 2, 11, 12, 7, 8, 3, 4, 13, 14, 9, 10),
      start: 90deg - 180deg / 14,
      detailed: false,
    ),
    (
      x: .49,
      labels: (1, 6, 7, 12, 13, 4, 5, 10, 11, 2, 3, 8, 9, 14),
      start: 90deg + 180deg / 14,
      detailed: true,
    ),
  )
  for link in links {
    for (j, label) in link.labels.enumerate() {
      let a = link.start - 360deg * j / 14
      let rr = (
        rad * if link.detailed and calc.rem(j, 2) == 1 { .65 } else { .86 }
      )
      content((link.x + rr * calc.cos(a), -1.36 + rr * calc.sin(a)), box(
        fill: white,
        inset: .15pt,
        text(size: 6.5pt)[#label],
      ))
    }
  }
  content((-.49, -1.77), text(size: 8pt)[Вершины одного типа])
  content((.49, -1.77), text(size: 8pt)[Вершины другого типа])
})
