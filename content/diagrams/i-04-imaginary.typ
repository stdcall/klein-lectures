#import "@preview/cetz:0.5.2"

// Four alternating elements on the real carrier; arrows distinguish the
// two orientations of the same elliptic involution.
#let involution-pairs(oriented: false) = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  set-style(stroke: .55pt, content: (padding: 1.5pt))
  line((-.4, 0), (3.4, 0))
  for (x, label, anchor) in (
    (0, $a$, "north"),
    (1.1, $b$, "south"),
    (1.7, $a'$, "north"),
    (3.2, $b'$, "south"),
  ) {
    circle((x, 0), radius: .04, fill: white)
    content((x, 0), label, anchor: anchor)
  }
  if oriented {
    line((1.28, .09), (1.65, .09), mark: (end: ">"))
    line((1.43, -.09), (1.06, -.09), mark: (end: ">"))
    let arc(cx, cy, start, end) = {
      let points = range(25).map(i => {
        let t = start + (end - start) * i / 24
        (cx + .15 * calc.cos(t), cy + .15 * calc.sin(t))
      })
      line(..points, mark: (end: ">", scale: .5))
    }
    arc(1.38, .32, 180deg, 360deg)
    arc(1.35, -.32, 180deg, 0deg)
  }
})

#let imaginary-coordinate() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  set-style(stroke: .55pt, content: (padding: 1.5pt))
  line((-.2, 0), (4.7, 0))
  for (x, label, anchor) in (
    (0, $0$, "north"),
    (.75, $u-v^2$, "south"),
    (1.25, $1$, "north"),
    (1.75, $u$, "north"),
    (2.25, $u+1$, "south"),
    (4.45, $infinity$, "north"),
  ) {
    circle((x, 0), radius: .04, fill: white)
    content((x, 0), label, anchor: anchor)
  }
})
