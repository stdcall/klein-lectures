#import "@preview/cetz:0.5.2"

// Projective schematic of the normal developable. Corresponding points
// of the conic and the contact curve lie on the same generators.
#let curvature-line() = cetz.canvas(length: 12mm, {
  import cetz.draw: *
  set-style(stroke: .55pt, content: (padding: 2pt))
  let apex = (-.55, .1)
  let conic(t) = (1.2 * calc.cos(t), 4.1 + .75 * calc.sin(t))
  let along(a, b, t) = (
    a.at(0) + t * (b.at(0) - a.at(0)),
    a.at(1) + t * (b.at(1) - a.at(1)),
  )
  let contact(t) = along(apex, conic(t), .43)
  let bezier(a, b, c, d) = range(31).map(i => {
    let t = i / 30
    let s = 1 - t
    (
      s * s * s * a.at(0)
        + 3 * s * s * t * b.at(0)
        + 3 * s * t * t * c.at(0)
        + t * t * t * d.at(0),
      s * s * s * a.at(1)
        + 3 * s * s * t * b.at(1)
        + 3 * s * t * t * c.at(1)
        + t * t * t * d.at(1),
    )
  })
  let top-left = (-1.05, 2.45)
  let top-right = (.85, 2.55)
  let bottom-right = (.88, 1.55)
  let bottom-left = (-1.1, 1.2)
  line(..bezier(top-left, (-.5, 2.7), (.3, 2.65), top-right))
  line(..bezier(top-right, (.52, 2.25), (.55, 1.9), bottom-right))
  line(..bezier(bottom-right, (.25, 1.7), (-.4, 1.5), bottom-left))
  line(..bezier(bottom-left, (-1.35, 1.5), (-1.3, 2.1), top-left))
  for i in range(7) {
    let t = 43deg + i * 15deg
    let q = conic(t)
    line(along(apex, q, -.08), along(apex, q, 1.035), stroke: .4pt)
  }
  line(..range(181).map(i => conic(i * 2deg)), stroke: .85pt)
  line(..range(61).map(i => contact(35deg + i * 1.75deg)), stroke: .85pt)
  for i in range(7) {
    let t = 43deg + i * 15deg
    circle(conic(t), radius: .04, fill: white)
    circle(contact(t), radius: .035, fill: white)
  }
  content((-1.15, 4.85), [Сферическая\ окружность], anchor: "east")
  content((-1.4, 2.65), [Линия\ кривизны], anchor: "east")
  line((-1.45, 2.4), contact(140deg))
  content((.7, 2.1), [Поверхность], anchor: "west")
})
