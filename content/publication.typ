#import "main-defs.typ": source

#let verso-one() = page(
  width: 160mm,
  height: 228mm,
  margin: (x: 16mm, y: 10mm),
  header: none,
  footer: none,
)[
  #set text(font: "Libertinus Serif", size: 10.5pt)
  #set par(leading: 0.3em, first-line-indent: 0pt)
  #source(4)
  ББК 22г\
  #h(10mm)К48\
  УДК 51(091)
  #place(top + left, dx: 65mm, dy: 0mm, block(
    width: 62mm,
    inset: (x: 4.5mm, y: 4mm),
    stroke: 0.5pt,
  )[
    #set text(size: 9pt, weight: "bold")
    Felix Klein\
    Vorlesungen über die Entwicklung\
    der Mathematik\
    im 19. Jahrhundert\
    Teil 1\
    Für den Druck bearbeitet\
    von R. Courant und O. Neugebauer

    Berlin\
    Verlag von Julius Springer 1926
  ])
  #place(top + left, dy: 75mm, block(width: 128mm)[
    #set par(justify: true, first-line-indent: 4mm)
    #strong[Клейн Ф. Лекции о развитии математики в XIX столетии]: В 2-х томах.
    Т. I: Пер. с нем./Под ред. М.М. Постникова. — М.: Наука. Гл. ред. физ.-мат.
    лит., 1989. — 456 с. — ISBN 5-02-013920-3.

    #set text(size: 9pt)
    Новый перевод первого тома классического труда по истории математики
    девятнадцатого столетия, написанного выдающимся немецким математиком,
    педагогом и деятелем математического просвещения Ф. Клейном (1849–1925).

    Первый перевод выходил в 1937 г.

    Для студентов, преподавателей, научных работников и любителей математики.
  ])
  #place(top + left, dy: 193mm, block(width: 62mm)[
    #set text(size: 9pt)
    К $frac(1602010000 - 011, 053(02)-89)$ 18-89

    ISBN 5-02-013920-3
  ])
  #place(top + left, dx: 63mm, dy: 194mm, block(width: 64mm)[
    #set text(size: 9pt)
    © Издательство «Наука».\
    #h(4mm)Главная редакция\
    #h(4mm)физико-математической литературы.\
    #h(4mm)Перевод на русский язык, 1989
  ])
]

#let verso-two() = page(
  width: 160mm,
  height: 228mm,
  margin: (x: 10mm, y: 11mm),
  header: none,
  footer: none,
)[
  #set text(font: "Libertinus Serif", size: 11pt)
  #set par(leading: 0.3em, first-line-indent: 0pt)
  #source(461)
  УДК 519
  #place(top + left, dy: 12mm, line(length: 140mm, stroke: 0.5pt))
  #place(top + left, dx: 20mm, dy: 17mm, block(width: 45mm)[
    #align(center)[Интернет-магазин]
    #v(3mm)
    #image("../assets/marks/mathesis.svg", width: 45mm)
    #v(2mm)
    #align(center, strong("http://shop.rcd.ru"))
  ])
  #place(top + left, dx: 75mm, dy: 21mm, block(width: 60mm)[
    #set text(weight: "bold", tracking: 1.8pt)
    • физика\
    • математика\
    • биология\
    • техника
  ])
  #place(top + left, dy: 53mm, line(length: 140mm, stroke: 0.5pt))
  #place(top + left, dy: 74mm, line(length: 140mm, stroke: 0.5pt))
  #place(top + left, dy: 76mm, image("../assets/marks/rfbr.svg", width: 24mm))
  #place(top + left, dx: 48mm, dy: 77mm, block(width: 92mm)[
    #set par(justify: true)
    Издание осуществлено при финансовой поддержке Российского фонда
    фундаментальных исследований по проекту №02-01-14125.
  ])
  #place(top + left, dy: 94mm, line(length: 140mm, stroke: 0.5pt))
  #place(top + left, dy: 115mm, block(width: 140mm)[
    *Клейн Ф.*\
    Лекции о развитии математики в XIX столетии. Том 2. — Москва-Ижевск:
    Институт компьютерных исследований, 2003, 240 стр.

    #set par(justify: true, first-line-indent: 8mm)
    Первый том книги Клейна «Лекции о развитии математики в XIX столетии» дважды
    издавался на русском языке (последнее издание вышло в издательстве «Наука» в
    1989 г.). Однако перевод второго тома так и не был сделан. Вместе с тем в
    нем обсуждаются интересные вопросы теории относительности (как специальной,
    так и общей) и ее геометрической интерпретации.

    Книга представляет большой интерес для физиков, математиков, специалистов и
    студентов, а также для историков науки.
  ])
  #place(top + left, dy: 168mm, [*ISBN 5-93972-208-3*])
  #place(top + left, dy: 182mm, block[
    © Перевод на русский язык,\
    #h(5mm)Институт компьютерных исследований, 2003
  ])
  #place(top + left, dy: 201mm, strong("http://rcd.ru"))
]

#let imprint-one() = page(
  width: 160mm,
  height: 228mm,
  margin: (left: 35mm, right: 25mm, top: 62mm, bottom: 20mm),
  header: none,
  footer: none,
)[
  #set text(font: "Libertinus Serif", size: 9pt)
  #set par(leading: 0.25em, first-line-indent: 0pt)
  #source(457)
  Клейн Феликс

  ЛЕКЦИИ О РАЗВИТИИ МАТЕМАТИКИ\
  В XIX СТОЛЕТИИ\
  ТОМ I

  #v(3mm)
  Редактор _В.В. Донченко_\
  Художественный редактор _Т.Н. Кольченко_\
  Технические редакторы _С.В. Геворкян, С.Н. Баронина_\
  Корректоры _Т.В. Обод, Т.А. Печко, Н.П. Круглова_

  Набор осуществлен в издательстве\
  на наборно-печатающих автоматах

  ИБ № 32773

  Сдано в набор 25.04.88. Подписано к печати 12.07.88\
  Формат 60 × 88/16. Бумага книжно-журнальная\
  Гарнитура Пресс-Роман. Печать офсетная\
  Усл. печ.л. 28,05. Усл. кр.-отт. 27,99. Уч.-изд.л. 31,19\
  Тираж 23000 экз. Тип.зак.4071. Цена 2 р. 50 к.

  Ордена Трудового Красного Знамени\
  издательство «Наука»\
  Главная редакция физико-математической литературы\
  117071 Москва В-71, Ленинский проспект, 15

  Типография им. Котлякова\
  издательства «Финансы и статистика»\
  Государственного комитета СССР\
  по делам издательств, полиграфии и книжной торговли\
  195273 Ленинград, ул. Руставели 13
]

#let imprint-two() = block(width: 100%, breakable: false, above: 3em)[
  #set text(font: "Libertinus Serif", size: 9pt)
  #set par(leading: 0.25em, first-line-indent: 0pt)
  #source(696)
  #align(center)[
    *Феликс Клейн*

    #text(size: 13pt)[Лекции о развитии математики в XIX столетии\ Том 2]

    _Дизайнер М. В. Ботя_\
    _Технический редактор А. В. Широбоков_\
    _Корректор М. А. Ложкина_

    #line(length: 100%, stroke: 0.5pt)
    Подписано в печать 29.09.02. Формат 60×84¹/₁₆. Печать офсетная.\
    Усл.-печ. л. 14,18. Уч.-изд. л. 14,34. Гарнитура Антиква.\
    Бумага офсетная № 1. Тираж 700 экз. Заказ № 1471.\
    АНО «Институт компьютерных исследований».\
    426034, г. Ижевск, ул. Университетская, 1. #text("http://rcd.ru"). E-mail:
    borisov\@rcd.ru\
    Лицензия на издательскую деятельность ЛУ № 084 от 03.04.00\
    Отпечатано в полном соответствии с качеством\
    предоставленных диапозитивов на ФГУИПП «Вятка».\
    610033, г. Киров, ул. Московская, 122.
    #line(length: 100%, stroke: 0.5pt)
  ]
]
