#import "@preview/cetz:0.5.2"

#let sheets-figure() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  // Two fundamental parallelograms, joined along the interior slit.
  let hatch(poly, direction) = {
    line(..poly, close: true, fill: white, stroke: .8pt)
    for k in range(-30, 40) {
      let a = (k * .16, -2)
      let b = (k * .16 + direction * 7, 5)
      let hits = ()
      for i in range(poly.len()) {
        let p = poly.at(i)
        let q = poly.at(calc.rem(i + 1, poly.len()))
        let vx = b.at(0) - a.at(0)
        let vy = b.at(1) - a.at(1)
        let wx = q.at(0) - p.at(0)
        let wy = q.at(1) - p.at(1)
        let det = vx * wy - vy * wx
        if calc.abs(det) > .0001 {
          let t = ((p.at(0) - a.at(0)) * wy - (p.at(1) - a.at(1)) * wx) / det
          let u = ((p.at(0) - a.at(0)) * vy - (p.at(1) - a.at(1)) * vx) / det
          if u >= 0 and u <= 1 {
            hits.push((a.at(0) + t * vx, a.at(1) + t * vy))
          }
        }
      }
      if hits.len() == 2 { line(..hits, stroke: .35pt) }
    }
  }
  hatch(((0, 0), (4.1, 0), (4.5, 2.2), (.4, 2.2)), 1)
  hatch(((1.8, -.3), (3.5, .45), (2.5, 2.05), (.75, 1.35)), -1)
  line((2.25, .2), (1.8, 1.45), stroke: 1.1pt)
})
