#import "@preview/cetz:0.5.2"

// Fermi coordinates on the unit sphere: meridians v=const are
// geodesics; u=0 is the equator and ds²=du²+cos²(u)dv².
#let patch(u, v) = {
  let x = calc.cos(u) * calc.cos(v)
  let y = calc.cos(u) * calc.sin(v)
  let z = calc.sin(u)
  (z + .3 * y, y - .25 * x)
}
#let path(f, a, b) = range(81).map(i => f(a + (b - a) * i / 80))

#let geodesic-strip() = cetz.canvas(length: 44mm, {
  import cetz.draw: *
  set-style(stroke: .7pt)
  let width = .35
  let levels = (-.45, -.15, .15, .45)
  for v in levels {
    line(..path(u => patch(u, v), -.08, .85))
    content(patch(width / 2, v), $delta$, anchor: "south", padding: 3pt)
  }
  for (u, body) in ((0, $u = 0$), (width, $u = delta u$)) {
    line(..path(v => patch(u, v), -.62, .62), stroke: 1pt)
    content(patch(u, .62), body, anchor: "south", padding: 4pt)
  }
  for v in (-.3, 0, .3) {
    content(patch(0, v), $dif$, anchor: "east", padding: 4pt)
  }
  let edge = calc.max(..levels.map(v => patch(.85, v).at(0))) + .05
  let top = (edge, patch(.85, .45).at(1))
  let bottom = (edge, patch(.85, -.45).at(1))
  cetz.decorations.flat-brace(
    top,
    bottom,
    name: "family",
    amplitude: .05,
    content-offset: .04,
  )
  content(
    "family.content",
    [Кривые $v = "const"$],
    anchor: "west",
    padding: 4pt,
  )
})

#let geodesic-quadrilateral() = cetz.canvas(length: 65mm, {
  import cetz.draw: *
  set-style(stroke: 1pt)
  let width = .4
  let lo = -.27
  let hi = .27
  for v in (lo, hi) {
    line(..path(u => patch(u, v), 0, width))
    content(
      patch(width / 2, v),
      $delta u$,
      anchor: if v == lo { "south" } else { "north" },
      padding: 4pt,
    )
  }
  for u in (0, width) {
    line(..path(v => patch(u, v), lo, hi))
  }
  content(patch(0, 0), $dif s = dif v$, anchor: "east", padding: 5pt)
  content(
    patch(width, 0),
    $dif s + 1/2 delta delta dif s$,
    anchor: "west",
    padding: 5pt,
  )
})
