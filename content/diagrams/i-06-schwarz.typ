#import "@preview/cetz:0.5.2"

#let poisson-chords() = cetz.canvas(length: 22mm, {
  import cetz.draw: *
  set-style(stroke: .65pt)
  let p = (.35, .15)
  circle((0, 0), radius: 1, stroke: 1pt)
  for theta in (0deg, 35deg, -35deg, 100deg) {
    let d = (calc.cos(theta), calc.sin(theta))
    let h = p.at(0) * d.at(0) + p.at(1) * d.at(1)
    let root = calc.sqrt(h * h + 1 - p.at(0) * p.at(0) - p.at(1) * p.at(1))
    let end(t) = (p.at(0) + t * d.at(0), p.at(1) + t * d.at(1))
    let a = end(-h - root)
    let b = end(-h + root)
    line(a, b)
    if theta == 100deg {
      circle(a, radius: .035, fill: white)
      circle(b, radius: .035, fill: white)
    }
  }
  circle(p, radius: .035, fill: white)
  content((p.at(0) + .16, p.at(1) + .14), [$x,y$])
})

#let alternating-disks() = cetz.canvas(length: 20mm, {
  import cetz.draw: *
  let d = 1.25
  let r = .8
  let x = (1 - r * r + d * d) / (2 * d)
  let theta = calc.acos(x)
  let phi = calc.acos((x - d) / r)
  let arc(cx, radius, start, end, dashed: false) = {
    let pts = range(101).map(j => {
      let t = start + (end - start) * j / 100
      (cx + radius * calc.cos(t), radius * calc.sin(t))
    })
    line(..pts, stroke: if dashed {
      (paint: black, thickness: .65pt, dash: "dashed")
    } else {
      1pt
    })
  }
  arc(0, 1, theta, 360deg - theta)
  arc(0, 1, -theta, theta, dashed: true)
  arc(d, r, -phi, phi)
  arc(d, r, phi, 360deg - phi, dashed: true)
  content((-.82, .92), [$K_1$])
  content((1.84, .77), [$K_2$])
  content((1.06, 0), [$1$])
  content((.57, 0), [$2$])
})
