#import "covers.typ": cover-line

#let title-one() = page(
  width: 160mm,
  height: 228mm,
  margin: 0pt,
  header: none,
  footer: none,
  fill: white,
)[
  #cover-line(82.5, 9, 39, 7.5, [Ф.Клейн])
  #cover-line(70, 27, 52.5, 9, [ЛЕКЦИИ])
  #cover-line(48, 39.5, 74.5, 9, [о РАЗВИТИИ])
  #cover-line(36.5, 51.5, 86, 9, [МАТЕМАТИКИ])
  #cover-line(82, 73.5, 6, 6, [в])
  #cover-line(89, 63.5, 33, 16, [XIX])
  #cover-line(73.5, 83, 49, 6, [столетии])
  #cover-line(
    104,
    98,
    18.5,
    5,
    [Том I],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    74.5,
    113,
    48,
    3.2,
    [ПОДГОТОВЛЕНО К ПЕЧАТИ],
    font: "Libertinus Serif",
    weight: "bold",
  )
  #cover-line(
    64.5,
    118,
    58,
    4,
    [_Р. Курантом и О. Нейгебауером_],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    53,
    129,
    69.5,
    4,
    [Перевод с немецкого _Н.М. Нагорного_],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    62.5,
    135.5,
    60,
    4,
    [Под редакцией _М.М. Постникова_],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #place(top + left, dx: 110mm, dy: 181mm, image(
    "../assets/marks/nauka.svg",
    width: 13mm,
    height: 19mm,
  ))
  #cover-line(
    90.5,
    204.7,
    32,
    2.9,
    [МОСКВА «НАУКА»],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    85,
    210,
    37.5,
    2.9,
    [ГЛАВНАЯ РЕДАКЦИЯ],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    48.5,
    214,
    74,
    2.9,
    [ФИЗИКО-МАТЕМАТИЧЕСКОЙ ЛИТЕРАТУРЫ],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    112,
    219.2,
    10.5,
    2.6,
    [1 9 8 9],
    font: "Libertinus Serif",
    weight: "regular",
  )
]

#let german-title() = page(
  width: 160mm,
  height: 228mm,
  margin: 0pt,
  header: none,
  footer: none,
  fill: white,
)[
  #let l(x, y, w, h, body, weight: "regular") = cover-line(
    x,
    y,
    w,
    h,
    body,
    font: "Libertinus Serif",
    weight: weight,
  )
  #l(45.5, 18.4, 69, 4, [DIE GRUNDLEHREN DER], weight: "bold")
  #l(25.5, 27, 109, 7.5, [MATHEMATISCHEN])
  #l(25.5, 39.5, 109, 7.5, [WISSENSCHAFTEN])
  #l(
    25.5,
    53.5,
    109,
    3.7,
    [IN EINZELDARSTELLUNGEN MIT BESONDERER],
    weight: "bold",
  )
  #l(
    25.5,
    60,
    109,
    3.7,
    [BERÜCKSICHTIGUNG DER ANWENDUNGSGEBIETE],
    weight: "bold",
  )
  #l(65.5, 71, 29, 2.9, [GEMEINSAM MIT], weight: "bold")
  #l(31, 77.5, 33, 3.7, [W. BLASCHKE])
  #l(74, 77.5, 20, 3.7, [M. BORN])
  #l(104, 77.5, 25.5, 3.7, [C. RUNGE†])
  #l(40.5, 82.4, 15, 2.1, [HAMBURG], weight: "bold")
  #l(75, 82.4, 18, 2.1, [GÖTTINGEN], weight: "bold")
  #l(108, 82.4, 18, 2.1, [GÖTTINGEN], weight: "bold")
  #l(60.5, 89.2, 39, 2.7, [HERAUSGEGEBEN VON], weight: "bold")
  #l(63, 94.2, 34, 3.7, [R. COURANT])
  #l(72, 100, 16, 2.1, [GÖTTINGEN], weight: "bold")
  #l(70.5, 112, 19, 3.2, [BAND XXV])
  #l(52, 117.5, 57, 3.7, [VORLESUNGEN ÜBER DIE])
  #l(41, 123, 78, 3.7, [ENTWICKLUNG DER MATHEMATIK])
  #l(60, 128.5, 40, 2.9, [IM 19. JAHRHUNDERT])
  #l(75, 133, 10.5, 2.7, [TEIL II])
  #l(76.5, 137.5, 7, 2.5, [VON])
  #l(67, 142, 26, 3.2, [FELIX KLEIN])
  #place(top + left, dx: 72mm, dy: 153mm, image(
    "../assets/marks/springer.svg",
    width: 17.5mm,
    height: 31mm,
  ))
  #l(71.5, 195, 18.5, 3.7, [B E R L I N])
  #l(45, 201, 74, 2.9, [V E R L A G V O N J U L I U S S P R I N G E R])
  #l(77, 207.5, 8, 2.6, [1 9 2 7])
]

#let title-two() = page(
  width: 160mm,
  height: 228mm,
  margin: 0pt,
  header: none,
  footer: none,
  fill: white,
)[
  #cover-line(
    67,
    24.5,
    26,
    4.5,
    [Ф. Клейн],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(25.5, 42, 109, 6.7, [ЛЕКЦИИ О РАЗВИТИИ])
  #cover-line(45, 52.3, 70, 6.7, [МАТЕМАТИКИ])
  #cover-line(39, 62.5, 82, 6.7, [В XIX СТОЛЕТИИ])
  #place(top + left, dx: 49.5mm, dy: 80.4mm, line(length: 62mm, stroke: 0.5pt))
  #place(top + left, dx: 62mm, dy: 84mm, line(length: 37mm, stroke: 0.5pt))
  #cover-line(67.5, 96, 25, 5.5, [ТОМ 2])
  #cover-line(
    38.5,
    116,
    84,
    4,
    [Перевод с немецкого В. А. Антонова],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    42.5,
    122,
    76.5,
    4,
    [под редакцией Б. П. Кондратьева],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #place(top + left, dx: 70mm, dy: 154mm, image(
    "../assets/marks/iki.svg",
    width: 31mm,
  ))
  #cover-line(
    60,
    184,
    42,
    4.5,
    [Москва ♦ Ижевск],
    font: "Libertinus Serif",
    weight: "regular",
  )
  #cover-line(
    75.5,
    190.8,
    11.5,
    4,
    [2003],
    font: "Libertinus Serif",
    weight: "regular",
  )
]
