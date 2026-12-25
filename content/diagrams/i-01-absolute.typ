#import "@preview/cetz:0.5.2"

#let absolute-figure() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  let half-side = 1
  set-style(stroke: .8pt, content: (padding: 2pt))
  circle((0, 0), radius: calc.sqrt(2) * half-side)
  rect((-half-side, -half-side), (half-side, half-side))
  line((0, 0), (0, half-side), mark: (end: ">"), stroke: .6pt)
  circle((0, 0), radius: .055, fill: white)
  content((0, half-side / 2), $e$, anchor: "west")
})
