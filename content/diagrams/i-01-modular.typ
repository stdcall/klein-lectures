#import "@preview/cetz:0.5.2"

// Images of {|Re z| <= 1/2, |z| >= 1} under S(z)=-1/z, T(z)=z+1.
// Equal parity of S,T gives the alternating hatch pattern.
#let modular-figure() = cetz.canvas(length: 17mm, {
  import cetz.draw: *
  let xmin = -1
  let xmax = 2.35
  let ymax = 2.45
  let clip-line(a, b, ..style) = {
    let lo = 0
    let hi = 1
    for (dim, low, high) in ((0, xmin, xmax), (1, -ymax, ymax)) {
      let step = b.at(dim) - a.at(dim)
      if calc.abs(step) < 1e-10 {
        if a.at(dim) < low or a.at(dim) > high { hi = -1 }
      } else {
        let t1 = (low - a.at(dim)) / step
        let t2 = (high - a.at(dim)) / step
        lo = calc.max(lo, calc.min(t1, t2))
        hi = calc.min(hi, calc.max(t1, t2))
      }
    }
    if lo <= hi {
      line(
        (
          a.at(0) + lo * (b.at(0) - a.at(0)),
          a.at(1) + lo * (b.at(1) - a.at(1)),
        ),
        (
          a.at(0) + hi * (b.at(0) - a.at(0)),
          a.at(1) + hi * (b.at(1) - a.at(1)),
        ),
        ..style,
      )
    }
  }
  let multiply(m, n) = (
    m.at(0) * n.at(0) + m.at(1) * n.at(2),
    m.at(0) * n.at(1) + m.at(1) * n.at(3),
    m.at(2) * n.at(0) + m.at(3) * n.at(2),
    m.at(2) * n.at(1) + m.at(3) * n.at(3),
  )
  let mobius(m, z) = {
    let (a, b, c, d) = m
    let (x, y) = z
    let den = (c * x + d) * (c * x + d) + c * c * y * y
    (((a * x + b) * (c * x + d) + a * c * y * y) / den, y / den)
  }
  let original = ()
  let rho-y = calc.sqrt(3) / 2
  for j in range(25) {
    original.push((-.5, rho-y * calc.exp(j / 24 * calc.ln(60 / rho-y))))
  }
  original.push((.5, 60))
  for j in range(24, -1, step: -1) {
    original.push((.5, rho-y * calc.exp(j / 24 * calc.ln(60 / rho-y))))
  }
  for j in range(1, 25) {
    let angle = 60deg + j / 24 * 60deg
    original.push((calc.cos(angle), calc.sin(angle)))
  }
  let queue = (((1, 0, 0, 1), 0),)
  let seen = (:)
  let tiles = ()
  let generators = ((0, -1, 1, 0), (1, 1, 0, 1), (1, -1, 0, 1))
  for depth in range(6) {
    let next = ()
    for (m, parity) in queue {
      let lead = m.find(x => x != 0)
      if lead < 0 { m = m.map(x => -x) }
      let key = repr(m)
      if key in seen { continue }
      seen.insert(key, true)
      tiles.push((original.map(z => mobius(m, z)), parity))
      for gen in generators { next.push((multiply(m, gen), 1 - parity)) }
    }
    queue = next
  }
  // Intersect diagonal hatch lines x-y=k with each polygon.
  for (polygon, parity) in tiles {
    if parity != 0 { continue }
    for sign in (-1, 1) {
      let poly = polygon.map(p => (p.at(0), sign * p.at(1)))
      for j in range(-65, 66) {
        let k = j * .075
        let hits = ()
        for i in range(poly.len()) {
          let a = poly.at(i)
          let b = poly.at(calc.rem(i + 1, poly.len()))
          let va = a.at(0) - a.at(1) - k
          let vb = b.at(0) - b.at(1) - k
          if (va <= 0 and vb > 0) or (vb <= 0 and va > 0) {
            let t = va / (va - vb)
            hits.push((
              a.at(0) + t * (b.at(0) - a.at(0)),
              a.at(1) + t * (b.at(1) - a.at(1)),
            ))
          }
        }
        hits = hits.sorted(key: p => p.at(0))
        for i in range(0, hits.len() - 1, step: 2) {
          clip-line(hits.at(i), hits.at(i + 1), stroke: .3pt)
        }
      }
    }
  }
  for (polygon, parity) in tiles {
    for sign in (-1, 1) {
      let poly = polygon.map(p => (p.at(0), sign * p.at(1)))
      for i in range(poly.len()) {
        clip-line(
          poly.at(i),
          poly.at(calc.rem(i + 1, poly.len())),
          stroke: .65pt,
        )
      }
    }
  }
  for sign in (-1, 1) {
    let poly = original.map(p => (p.at(0), sign * p.at(1)))
    for i in range(poly.len()) {
      clip-line(
        poly.at(i),
        poly.at(calc.rem(i + 1, poly.len())),
        stroke: 1.25pt,
      )
    }
  }
  set-style(content: (padding: 1.5pt))
  line((xmin - .12, 0), (xmax + .25, 0), mark: (end: ">"), stroke: .5pt)
  line((0, -ymax), (0, ymax + .25), mark: (end: ">"), stroke: .5pt)
  for x in (-.5, 0, .5) { circle((x, 0), radius: .035, fill: white) }
  circle((0, 1), radius: .035, fill: white)
  circle((.5, rho-y), radius: .035, fill: white)
  let label(body) = box(fill: white, inset: .6pt, body)
  content((-.5, 0), label($-1 slash 2$), anchor: "north-east")
  content((0, 0), label($0$), anchor: "north-east")
  content((.5, 0), label($1 slash 2$), anchor: "north-west")
  content((0, 1), label($J=1$), anchor: "south-east")
  content((.5, rho-y), label($J=0$), anchor: "south-west")
  content((0, ymax + .25), $J=infinity$, anchor: "west")
  content((1.45, ymax + .25), [$omega$-плоскость])
})
