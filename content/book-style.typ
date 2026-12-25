#import "editorial.typ": bib-labels, bib-ref

#let short-titles = (
  "ii:geometric-meaning": [Геометрическое значение числовых комплексов],
  "ii:bilinear-forms": [О билинейных формах],
  "ii:vector-analysis": [Линейные инварианты и векторный анализ],
  "ii:orthogonal-group": [Переход к однородной ортогональной группе],
  "ii:vector-tensor-algebra": [Векторная и тензорная алгебра],
  "ii:invariant-methods": [Теория инвариантов в векторном исчислении],
  "ii:vector-history": [Развитие учения о векторах после Максвелла],
  "ii:galilean-mechanics": [Небесная механика и группа Галилея–Ньютона],
  "ii:galilean-group": [Группа дифференциальных уравнений задачи $n$ тел],
  "ii:mechanical-integrals": [Десять общих интегралов задачи $n$ тел],
  "ii:lorentz-electrodynamics": [Электродинамика Максвелла и группа Лоренца],
  "ii:electricity-atomism": [Электричество и атомные представления после 1873
    г.],
  "ii:maxwell-mathematical-development": [Математическая обработка теории
    Максвелла],
  "ii:relativity-spread": [Дальнейшее распространение новой доктрины],
  "ii:integral-maxwell": [Уравнения Максвелла в интегральной форме],
  "ii:four-potential": [Четырехмерный потенциал и вариационный принцип],
  "ii:lorentz-applications": [Применения четырехмерного анализа],
  "ii:physical-spacetime": [Физические дополнения к картине мира],
  "ii:wave-equation-history": [История интегрирования волнового уравнения],
  "ii:geometrical-optics": [Геометрическая оптика и уравнения Максвелла],
  "ii:relativistic-mechanics": [Механика и теория относительности группы
    Лоренца],
  "ii:galilean-limit": [От группы Лоренца к группе Галилея–Ньютона],
  "ii:lagrangian-mechanics": [Общие лагранжевы уравнения классической механики],
  "ii:lagrangian-galilean-groups": [Группа $G_infinity$ и группа
    Галилея–Ньютона],
  "ii:gaussian-surfaces": [Внутренняя геометрия двумерных многообразий],
  "ii:gaussian-basic-invariants": [Теория Гаусса с точки зрения инвариантов],
  "ii:analytic-gaussian-curvature": [Аналитическое представление меры кривизны
    $K$],
  "ii:riemann-curvature-proof": [Доказательство формулы Римана],
  "ii:binary-metric-equivalence": [Эквивалентность двух бинарных $d s^2$],
  "ii:first-differential-forms": [Формы с одними первыми дифференциалами],
  "ii:riemannian-geodesic-equations": [Уравнения геодезических линий и
    инварианты],
  "ii:riemann-normal-coordinates": [Римановы нормальные координаты],
  "ii:sectional-curvature-geometry": [Геометрическое истолкование $K_R$],
  "ii:directional-curvature-geometry": [Инвариант направления и осреднение
    кривизны],
  "ii:constant-curvature-equivalence": [Проблема эквивалентности при постоянной
    кривизне],
  "ii:post-riemann-personalities": [Ученые, выступившие около 1870 г., и их
    влияние],
  "ii:covariant-differentiation": [Липшиц и Кристоффель. Дифференцирование
    инвариантов],
  "ii:lie-infinitesimal-invariants": [Инварианты и бесконечно малые
    преобразования Ли],
)

#let running-head(loc) = {
  let phys = loc.page()
  let n = counter(page).at(loc).first()
  let chapters = query(heading.where(level: 2)).filter(
    it => it.location().page() <= phys,
  )
  if chapters.len() == 0 { return }
  let chapter = chapters.last()
  if chapter.location().page() == phys { return }
  set text(size: 9pt, weight: "semibold")
  set par(justify: false, first-line-indent: 0pt)
  let title = chapter.body
  if chapter.numbering != none {
    let count = counter(heading).at(chapter.location()).at(1)
    let short = (
      [Элементарное введение в основные понятия теории],
      [СТО в механике и математической физике],
      [Группы аналитических точечных преобразований],
    )
    title = [Глава #count. #short.at(count - 1, default: chapter.body)]
    if calc.odd(n) {
      let sub = query(heading).filter(it => (
        it.level >= 3
          and it.level < 6
          and it.location().page() >= chapter.location().page()
          and it.location().page() <= phys
          and it.supplement != [Тема]
      ))
      if sub.len() > 0 {
        let it = sub.last()
        let number = counter(heading).at(it.location())
        let prefix = if it.numbering == none {
          []
        } else if it.level >= 4 {
          [#numbering("A.", number.at(2)) #numbering(it.numbering, ..number) ]
        } else {
          [#numbering(it.numbering, ..number) ]
        }
        let key = if it.has("label") { str(it.label) } else { "" }
        title = prefix + short-titles.at(key, default: it.body)
      }
    }
  } else if chapter.has("label") and chapter.label == <ii:preface> {
    title = [О втором томе Ф. Клейна]
  }
  let short = smallcaps(title)
  if measure(short, width: 500mm).width > 110mm {
    short = text(size: 8pt, short)
  }
  let folio = text(size: 10pt, str(n))
  grid(
    columns: (7mm, 1fr, 7mm),
    align: (left, center, right),
    if calc.even(n) { folio }, short, if calc.odd(n) { folio },
  )
}

#let book(body) = {
  set page(
    width: 160mm,
    height: 228mm,
    margin: (x: 17mm, top: 17mm, bottom: 18mm),
    numbering: "1",
    header: context {
      counter(footnote).update(0)
      if query(heading.where(level: 1).before(here())).len() == 2 {
        running-head(here())
      }
    },
    footer: context {
      let n = counter(page).get().first()
      if query(heading.where(level: 1).before(here())).len() < 2 {
        align(
          if calc.even(n) { left } else { right },
          text(
            size: 10pt,
            weight: "semibold",
            counter(page).display(),
          ),
        )
      }
    },
  )
  set text(
    font: ("Libertinus Serif", "STIX Two Math"),
    size: 11pt,
    lang: "ru",
    fill: rgb("1b1918"),
  )
  show math.equation: set text(font: "STIX Two Math")
  show table: it => block(width: 100%, breakable: false, it)
  set par(
    leading: .51em,
    spacing: .58em,
    first-line-indent: 1.25em,
    justify: true,
  )
  set list(spacing: .56em)
  set enum(spacing: .56em)
  // Простые пункты со сносками размещаются непосредственно в потоке
  // страницы, чтобы номер и текст сноски не расходились на границе листов.
  show enum: it => {
    let parts = it
      .children
      .map(item => {
        let body = item.body
        if body.has("children") { body.children } else { (body,) }
      })
      .flatten()
    if (
      not parts.any(p => p.func() == footnote)
        or parts.any(p => (
          p.func() == parbreak
            or p.func() in (enum, list, figure, block, table)
            or (p.func() == math.equation and p.block)
        ))
    ) { return it }
    let n = if it.start == auto { 1 } else { it.start }
    let marks = ()
    for item in it.children {
      if item.has("number") and type(item.number) == int { n = item.number }
      marks.push(numbering(it.numbering, n))
      n += 1
    }
    let width = calc.max(..marks.map(mark => measure(mark).width))
    set par(hanging-indent: width + it.body-indent, first-line-indent: 0pt)
    for (i, item) in it.children.enumerate() {
      par(
        box(width: width, align(right, marks.at(i)))
          + h(it.body-indent)
          + item.body,
      )
    }
  }
  show enum: set par(first-line-indent: 0pt)
  show list: set par(first-line-indent: 0pt)
  show ref: it => {
    let el = it.element
    if el == none and sys.inputs.at("stage", default: "draft") == "draft" {
      if type(it.supplement) == content { it.supplement } else { it }
    } else if el != none and it.target in bib-labels {
      bib-ref(it.target, el.location())
    } else if el != none and el.func() == heading and it.supplement == [гл.] {
      let loc = el.location()
      let number = counter(heading).at(loc).last()
      link(loc, [гл.~#text(weight: "semibold", str(number))])
    } else if el != none and it.supplement in ([Стр.], [стр.]) {
      let loc = el.location()
      let number = counter(page).at(loc).first()
      link(loc, [#it.supplement~#text(weight: "semibold", str(number))])
    } else if el != none and type(it.supplement) == content {
      link(el.location(), it.supplement)
    } else if el != none and el.func() == heading and el.level in (4, 5, 6, 7) {
      let loc = el.location()
      let number = counter(heading).at(loc)
      let mark = numbering(el.numbering, ..number)
      if type(mark) == str and mark.starts-with("§") {
        link(loc, [§~#text(weight: "semibold", str(number.last()))])
      } else {
        link(loc, mark)
      }
    } else if el != none and el.func() == math.equation {
      let loc = el.location()
      link(loc, text(weight: "semibold", numbering(
        el.numbering,
        ..counter(math.equation).at(loc),
      )))
    } else {
      it
    }
  }
  show math.equation.where(block: true): set block(
    above: .82em,
    below: .82em,
  )
  // В правом поле формулы оставляем место для номера и просвета.
  show math.equation.where(block: true): it => context {
    if it.numbering == none { return it }
    let display = math.equation(it.body, block: true)
    let available = page.width - page.margin.left - page.margin.right
    let label = numbering(
      it.numbering,
      ..counter(math.equation).at(it.location()),
    )
    let limit = available - 2 * (measure(label).width + 0.7 * text.size)
    let width = measure(display).width
    if width > limit {
      text(size: text.size * (limit / width), it)
    } else {
      it
    }
  }
  set footnote(numbering: "1)")
  set footnote.entry(clearance: 1.1em, gap: .4em, indent: 1em)
  show footnote.entry: it => {
    context {
      let mark = it.note.location().page()
      let note = here().page()
      if sys.inputs.at("stage", default: "draft") == "final" {
        assert(
          mark == note,
          message: "Страницы знака и сноски: " + repr((mark, note)),
        )
      }
    }
    it
  }
  show footnote.entry: set text(size: 9pt)
  show footnote.entry: set par(leading: .45em)
  show regex("([Тт]\\. [еодпк]|[Ии]\\. [о]|[Нн]\\. э)\\."): it => {
    it.text.replace(" ", "\u{a0}")
  }
  show regex(" [—]"): it => "\u{a0}—"
  show heading.where(level: 1): it => none
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    if it.numbering != none { counter(math.equation).update(0) }
    block(
      width: 100%,
      above: 0pt,
      below: 1.55em,
      sticky: true,
      align(
        if it.numbering == none { left } else { right },
        {
          set text(weight: "bold", size: 15pt, hyphenate: false)
          set par(justify: false)
          if it.numbering != none {
            text(
              size: 12pt,
              style: "italic",
              counter(heading).display(it.numbering),
            )
            linebreak()
          }
          it.body
          if it.supplement != none and it.supplement != [] {
            text(size: 11pt, weight: "regular", footnote(it.supplement))
          }
        },
      ),
    )
  }
  show heading.where(level: 3): it => {
    if it.supplement == [Тема] { return }
    block(above: 1.55em, below: .85em, sticky: true, {
      set text(size: 13pt, weight: "bold")
      if it.numbering != none { counter(heading).display(it.numbering) + [ ] }
      it.body
      if (
        it.numbering != none and it.supplement != none and it.supplement != []
      ) {
        footnote(it.supplement)
      }
    })
  }
  show heading.where(level: 4).or(heading.where(level: 5)): it => {
    if it.supplement == [Тема] { return }
    block(above: 1.45em, below: .85em, sticky: true, {
      set text(size: 11.6pt, weight: "bold")
      if it.numbering != none { counter(heading).display(it.numbering) + [ ] }
      it.body
      if it.supplement != none { it.supplement }
    })
  }
  show heading.where(level: 6).or(heading.where(level: 7)): it => {
    if it.supplement == [Тема] { return }
    block(above: 1.15em, below: .7em, sticky: true, {
      set text(size: if it.level == 6 { 11pt } else { 10.6pt }, style: "italic")
      if it.numbering != none { counter(heading).display(it.numbering) + [ ] }
      it.body
      if it.supplement != none { it.supplement }
    })
  }
  body
}
