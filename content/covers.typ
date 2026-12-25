// Printed cover lettering remains searchable text; ornaments are vectors.
#let cover-line(
  x,
  y,
  w,
  h,
  body,
  fill: black,
  font: "EB Garamond",
  weight: 800,
) = context {
  let t = text(
    font: font,
    weight: weight,
    size: 30pt,
    fill: fill,
    top-edge: "bounds",
    bottom-edge: "bounds",
    body,
  )
  let m = measure(t, width: 1000mm)
  place(top + left, dx: x * 1mm, dy: y * 1mm, scale(
    x: w * 1mm / m.width * 100%,
    y: h * 1mm / m.height * 100%,
    origin: top + left,
    reflow: false,
    box(width: m.width, t),
  ))
}

#let cover-one(anchor) = page(
  width: 160mm,
  height: 228mm,
  margin: 0pt,
  header: none,
  footer: none,
  fill: rgb("604b3f"),
)[
  #anchor
  #let gold = rgb("b3a16d")
  #let blind = rgb("59463c")
  #place(top + left, dx: 0mm, dy: 56mm, line(
    start: (0mm, 0mm),
    end: (78mm, -56mm),
    stroke: 0.3pt + blind,
  ))
  #for n in range(5) {
    place(top + left, dx: 0mm, dy: (81 + n * 6) * 1mm, line(
      start: (0mm, 0mm),
      end: ((160 - n * 6) * 1mm, (147 - n * 6) * 1mm),
      stroke: 0.35pt + blind,
    ))
  }
  #cover-line(89, 13, 57, 11, [Ф.Клейн], fill: gold)
  #cover-line(69, 33.5, 77, 14, [ЛЕКЦИИ], fill: gold)
  #cover-line(38, 51, 108, 13, [о РАЗВИТИИ], fill: gold)
  #cover-line(21, 68.5, 125, 13, [МАТЕМАТИКИ], fill: gold)
  #cover-line(86, 100, 9, 8.5, [в], fill: gold)
  #cover-line(96.5, 86, 49, 23, [XIX], fill: gold)
  #cover-line(74, 113.5, 72, 9.5, [столетии], fill: gold)
  #place(top + left, dx: 105mm, dy: 126mm, circle(
    radius: 16mm,
    stroke: 0.35pt + blind,
    fill: none,
  ))
  #cover-line(116.5, 134, 9, 17, [I], fill: blind)
]

#let cover-two(anchor) = page(
  width: 160mm,
  height: 228mm,
  margin: 0pt,
  header: none,
  footer: none,
  fill: rgb("4d3539"),
)[
  #anchor
  #let red = rgb("b85450")
  #let rule-red = rgb("9c444e")
  #let gold = rgb("c29b63")
  #for n in range(19) {
    let x = 65 + n * 5.2
    let h = 3 + n * 4.65
    place(top + left, dx: x * 1mm, dy: 0mm, line(
      start: (0mm, 0mm),
      end: (0mm, h * 1mm),
      stroke: 1.05pt + rule-red,
    ))
  }
  #place(top + left, dx: 156mm, dy: 0mm, line(
    start: (0mm, 0mm),
    end: (0mm, 87mm),
    stroke: 1.05pt + rule-red,
  ))
  #place(top + left, dx: 5mm, dy: 228mm, line(
    start: (0mm, 0mm),
    end: (151mm, -141mm),
    stroke: 1.05pt + rule-red,
  ))
  #place(top + left, dx: 23mm, dy: 228mm, line(
    start: (0mm, 0mm),
    end: (137mm, -128mm),
    stroke: 1.05pt + rule-red,
  ))
  #cover-line(18.5, 28, 46, 7, [Ф. Клейн], fill: gold)
  #cover-line(
    18.5,
    47,
    53,
    8.5,
    [ЛЕКЦИИ],
    fill: red,
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    18.5,
    62,
    83,
    8.5,
    [О РАЗВИТИИ],
    fill: red,
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    18.5,
    77,
    88,
    8.5,
    [МАТЕМАТИКИ],
    fill: red,
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    18.5,
    92,
    110,
    8.5,
    [В XIX СТОЛЕТИИ],
    fill: red,
    font: "Libertinus Serif",
    weight: "regular",
  )
  #place(top + left, dx: 29mm, dy: 118mm, circle(
    radius: 9mm,
    stroke: 0.55pt + red,
    fill: none,
  ))
  #cover-line(32.4, 122, 11, 10.5, [II], fill: red)
  #place(top + left, dx: 110mm, dy: 193mm, image(
    "../assets/marks/iki-gold.svg",
    width: 25mm,
  ))
]
