#import "main-defs.typ": *
#import "diagrams/ii-03-surfaces.typ": *

#para[Доказательство формулы Римана и различные дополнения к
  ней] <ii:riemann-curvature-proof>
#source(643)
Доказательство формулы @eq:ii-3-riemann-curvature-formula не требуется проводить
для произвольно заданного $dif s^2$; напротив, поскольку правая часть
@eq:ii-3-riemann-curvature-formula, во всяком случае, инвариантна, достаточно
проверить ее соответствие определениям @ii:gaussian-curvature-introduction[§4]
_в случае использования нормальных координат Римана_#metadata(
  "page",
) <ii:call-03-02>@ii:note-03-02[#super[\*]].

Но такое доказательство удается без длинных расчетов:
#enum(
  numbering: "a)",
  [Поскольку при выходе геодезических траекторий из начальной точки высшие члены
    разложений по $x, y$ не сразу вступают в игру, мы можем работать с
    приближенным представлением @eq:ii-3-normal-metric-leading-term
    @ii:gaussian-curvature-introduction[§4], которое сейчас принимает вид:
    #equation[$
      dif s^2 = dif x_1^2 + dif x_2^2 + alpha(x_2^2 dif x_1^2 + x_1^2 dif x_2^2 - 2x_1 x_2 dif x_1 dif x_2).
    $] <eq:ii-3-indexed-normal-metric>
  ],
  [Согласно уравнениям @eq:ii-3-polarized-geodesic-equations, в нашем случае
    значения вторых дифференциалов
    $
      dif^2 x_1, dif^2 x_2, dif delta x_1, dif delta x_2, delta^2 x_1, delta^2 x_2
    $
    начинают от нуля.],
  [Вследствие этого расчет $lr([Omega])$ по его выражению
    $
      Omega = delta delta sum_(i,k) a_(i k) dif x_i dif x_k - 2 dif delta sum_(i,k) a_(i k) dif x_i delta x_k + dif dif sum_(i,k) a_(i k) delta x_i delta x_k
    $
    сводится к варьированию только $a_(i k)$. Начальный отрезок
    $dif x_1^2 + dif x_2^2$ ряда @eq:ii-3-indexed-normal-metric, имея постоянные
    коэффициенты, не дает при этой последней операции никакого вклада. От
    дальнейших членов таковой получается последовательно в виде
    $
      alpha lr({delta delta(x_2^2 dif x_1^2 - 2x_1 x_2 dif x_1 dif x_2 + x_1^2 dif x_2^2) - \ - 2 dif delta(x_2^2 dif x_1 delta x_1 - x_1 x_2 dif x_1 delta x_2 - x_1 x_2 delta x_1 dif x_2 + x_1^2 dif x_2 delta x_2) + \ + dif dif(x_2^2 delta x_1^2 - 2x_1 x_2 delta x_1 delta x_2 + x_1^2 delta x_2^2)}).
    $
    От каждой горизонтали вклад на самом деле одинаков:
    $ 2 alpha (delta x_2 dif x_1 - delta x_1 dif x_2)^2, $
    так что вместе получается #equation[$
      lr([Omega]) = 6 alpha (delta x_2 dif x_1 - delta x_1 dif x_2)^2.
    $] <eq:ii-3-normal-riemann-invariant>
  ],
  [#source(644)
    С другой стороны, по формуле @eq:ii-3-surface-area
    @ii:gaussian-basic-invariants[§3]: #equation[$
      4 triangle^2 = (delta x_2 dif x_1 - delta x_1 dif x_2)^2,
    $] <eq:ii-3-normal-surface-area>
    так что @eq:ii-3-riemann-curvature-formula дает
    $ K = -3 alpha $
    в согласии с первоначальным определением $K$, отраженным в формуле
    @eq:ii-3-gaussian-curvature-normal-coefficient,
    @ii:gaussian-curvature-introduction[§4].],
)
Это доказательство мы сопроводим еще другим истолкованием величины $K$.
#enum(
  numbering: "1.",
  [Рассмотрим опять гауссовы координаты так, как они вводились и обозначались в
    @eq:ii-3-gaussian-normal-coordinates, с $dif s^2 = dif u^2 + G dif v^2$, где
    $u = "const"$ представляют собой параллельные кривые, а $v = "const"$
    ортогональные к ним (геодезические) траектории. Ограничим наше рассмотрение
    полосой вдоль $u = 0$ и в соответствии с этим используем разложение $G$ в
    ряд по степеням $u$ вплоть до членов второй степени: #next-equation(
      41,
    )#equation[$
      dif s^2 = dif u^2 + (phi(v) + u psi(v) + u^2 chi(v)) dif v^2.
    $] <eq:ii-3-fermi-metric-expansion>
    Функциональным преобразованием $v$ можно добиться, чтобы соблюдалось
    $phi(v) = 1$. Допустим также, что кривая $u = 0$ была построена как
    геодезическая. Вдоль $u = 0$ должны тогда соблюдаться уравнения
    $ Psi_u lr((dif, dif)) = 0, quad Psi_v lr((dif, dif)) = 0 $
    (@eq:ii-3-polarized-geodesic-equations). Но вдоль $u = 0$ само собой
    $dif u = dif^2 u = 0$, а $dif v$ совпадает с длиной дуги $dif s$, значит, на
    этой дуге $dif^2 v = 0$. Согласно привлеченным уравнениям, $G_u$ исчезает
    вдоль $u = 0$. Это просто означает $psi(v) = 0$ и в результате: #equation[$
      dif s^2 = dif u^2 + (1 + u^2 chi(v)) dif v^2.
    $] <eq:ii-3-geodesic-strip-metric>
  ],
  [Для понимания, что такое $lr([Omega])$, взглянем на @fig:ii-3-geodesic-strip
    (где вектор $delta$, привязанный к каждой точке $u = 0$, определяется как
    отрезок кривой $v = "const"$, проходящей через ту же точку, между $u = 0$ и
    $u = delta u$, причем значение $delta u$ произвольно, но одно и то же для
    всех $v$).

    Мы уже отметили (при следовании вдоль $u = 0$) $dif^2 u = 0, dif^2 v = 0$, к
    этому еще добавляется $dif delta u = 0$ и (раз принято $delta v = 0$)
    $dif delta v = 0$ и $delta^2 v = 0$. Но каждая линия $v = "const"$ тоже
    относится к геодезическим, и вдоль нее $delta s$ совпадает с $delta u$.
    Поэтому надо положить $delta^2 u = 0$. Опять-таки и в этом случае можно
    рассчитать $lr([Omega])$, обращая внимание только на члены с первыми
    дифференциалами.
    #source(645)
    #figure(
      geodesic-strip(),
      caption: [],
      supplement: [Рис.],
    ) <fig:ii-3-geodesic-strip>
  ],
  [Прямой расчет $lr([Omega])$ дает теперь просто $chi(v) = -K$, так что (все
    время вблизи $u = 0$) #equation[$
      dif s^2 = dif u^2 + (1 - u^2 dot K) dif v^2.
    $] <eq:ii-3-fermi-curvature-metric>
    Замечаем мимоходом: если между двумя произвольными точками с $u = 0$
    провести еще какую-либо другую дугу, то значение интеграла
    $ integral (dif s^2)/(dif t^2) dif t $
    на ней превысит такой же интеграл, взятый вдоль $u = 0$, на величину
    #equation[$
      integral lr([lr(((dif u)/(dif t)))^2 - K u^2 lr(((dif v)/(dif t)))^2]) dif t.
    $] <eq:ii-3-geodesic-second-variation>
    Отсюда следуют известные утверждения о второй вариации длин кривых
    относительно геодезической линии $u = 0$, в частности, что эта вариация
    всегда положительна при отрицательном $K$ (#person(
      "Якоби",
      123,
    )Якоби)#note[Werke IV, S. 39–55.].],
  [Важнее, однако, оказывается простая геометрическая интерпретация $K$,
    отличная от уже указанных. Для более удобного выписывания обозначений
    изобразим отдельный четырехугольник @fig:ii-3-geodesic-strip в увеличенном
    масштабе (@fig:ii-3-geodesic-quadrilateral). Формула
    @eq:ii-3-fermi-curvature-metric дает нам тогда
    $1/2 delta delta dif s^2 = -K delta u^2 dif s^2$, или #equation[$
      K = -1/2 (delta delta dif s^2)/(delta u^2 dif s^2).
    $] <eq:ii-3-curvature-second-length-variation>
    #figure(
      geodesic-quadrilateral(),
      caption: [],
      supplement: [Рис.],
    ) <fig:ii-3-geodesic-quadrilateral>
    #source(646)
    Эта формула независима от азимута линии $u = 0$, выбираемой из пучка
    геодезических, проходящих через точку, в которой требуется найти $K$. Такая
    интерпретация $K$ (которой я обязан Каратеодори) настолько красива, что я не
    мог пройти мимо нее, хотя в дальнейшем и не использую. Отличие этого подхода
    к заданию $K$ в сравнении с более ранним выступает, думается, всего яснее,
    если представить себе систему координат, образованную меридианами и
    параллелями на поверхности земного шара. В обоих случаях рассматриваем мы
    переменность длины отрезка параллели, заключенного между двумя меридианами:
    в первом случае вблизи полюса, во втором вблизи экватора.],
)
