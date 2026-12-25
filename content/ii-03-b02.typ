#import "main-defs.typ": *

#para[О дифференциальных уравнениях геодезических
  линий] <ii:surface-geodesic-equations>
#source(633)
#enum(
  numbering: "1.",
  [Для геодезических линий, соотнесенных с элементом дуги
    @eq:ii-3-gaussian-metric, мы имеем сперва дело с вариационным принципом
    #equation[$
      delta overline(underline(integral)) sqrt(E dif u^2 + 2F dif u dif v + G dif v^2) = 0,
    $] <eq:ii-3-surface-length-action>
    где по выбору можно рассматривать то $u$, то $v$ в качестве независимой
    переменной. Как объяснено в @ii:mechanical-geodesics, соотношение
    @eq:ii-3-surface-length-action эквивалентно #equation[$
      delta overline(underline(integral)) (E dot(u)^2 + 2F dot(u) dot(v) + G dot(v)^2) dif t = 0;
    $] <eq:ii-3-surface-energy-action>
    этим геодезические линии представляются как траектории точки, не
    испытывающей силового воздействия. Для определения геодезических линий
    получаем, следовательно, пару лагранжевых дифференциальных уравнений
    #equation[$
      2 (dif(E dot(u) + F dot(v)))/(dif t) &= E_u dot(u)^2 + 2F_u dot(u) dot(v) + G_u dot(v)^2, \ 2 (dif(F dot(u) + G dot(v)))/(dif t) &= E_v dot(u)^2 + 2F_v dot(u) dot(v) + G_v dot(v)^2,
    $] <eq:ii-3-surface-lagrange-equations>
    #source(634)
    в раскрытом виде гласящих: #equation[$
      2E dot.double(u) + 2F dot.double(v) + E_u dot(u)^2 + 2E_v dot(u) dot(v) + (2F_v - G_u) dot(v)^2 &= 0, \ 2F dot.double(u) + 2G dot.double(v) + (2F_u - E_v) dot(u)^2 + 2G_u dot(u) dot(v) + G_v dot(v)^2 &= 0.
    $] <eq:ii-3-expanded-geodesic-equations>
    Постоянство живой силы выявляется, если умножить левые части соответственно
    на $dot(u)$ и $dot(v)$ и сложить; действительно, тогда получаем
    $ dif/(dif t) (E dot(u)^2 + 2F dot(u) dot(v) + G dot(v)^2) = 0. $
    Мы можем (ср. выше @ii:mechanical-geodesics) конкретно положить #equation[$
      E dot(u)^2 + 2F dot(u) dot(v) + G dot(v)^2 = 1.
    $] <eq:ii-3-unit-geodesic-speed>
    Тогда $t$ совпадает с длиной дуги вдоль геодезической линии, а взятые по $t$
    производные $dot(u), dot(v), dot.double(u), dot.double(v)$ также получают
    простое, чисто геометрическое истолкование.],
  [После такой подготовки становится удобнее для названных производных
    обращаться не только к способу записи по Лейбницу
    $(dif u)/(dif t), dots, (dif^2 u)/(dif t^2), dots$, но и к умножению на
    стоящую в знаменателе степень $dif t$, чтобы с _дифференциалами_
    $ dif u, dif v, dif^2 u, dif^2 v $
    можно было оперировать _непосредственно_. Так постоянно делалось в 18-м
    столетии, а в дифференциальной геометрии осталось обычным со времен Гаусса.
    Строгость обозначения нужных понятий при этом не претерпевает ущерба, но,
    видимо, удается избежать лишней тяжеловесности формул.

    Соответственно умножим уравнения @eq:ii-3-expanded-geodesic-equations на
    $dif t^2$ и обозначим новые левые части через $2 Psi_u, 2 Psi_v$:
    #equation[$
      2 Psi_u &= 2E dif^2 u + 2F dif^2 v + E_u dif u^2 + 2E_v dif u dif v + (2F_v - G_u) dif v^2, \ 2 Psi_v &= 2F dif^2 u + 2G dif^2 v + (2F_u - E_v) dif u^2 + 2G_u dif u dif v + G_v dif v^2.
    $] <eq:ii-3-geodesic-differential-covector>
    Поведение уравнений @eq:ii-3-expanded-geodesic-equations по отношению к
    произвольным точечным преобразованиям на основе сказанного в
    @ii:lagrangian-equations[A §1] можно теперь охарактеризовать следующим
    образом:
    #enum(
      numbering: "a)",
      [Если под $delta u, delta v$ понимать произвольную «вариацию» параметров
        $u, v$, то сумма #equation[$
          Psi_u delta u + Psi_v delta v
        $] <eq:ii-3-geodesic-virtual-invariant>
        инвариантна (и, стало быть, $Psi_u, Psi_v$ образуют вектор,
        контрагредиентный к $delta u, delta v$).],
      [#source(635)
        Раскрытие смысла этого утверждения достигается проще всего, если
        сообразить, что @eq:ii-3-geodesic-virtual-invariant можно переписать как
        лагранжево центральное уравнение: #equation[$
          dif(E dif u delta u + F(dif u delta v + delta u dif v) + G dif v delta v) \
          - delta lr(( (E dif u^2 + 2F dif u dif v + G dif v^2)/2 )).
        $] <eq:ii-3-surface-central-equation>
      ],
      [Дифференциальные уравнения геодезических линий эквивалентны требованию,
        чтобы выражение @eq:ii-3-surface-central-equation исчезало для
        произвольно выбранных $delta u, delta v$ (принцип виртуальных
        сдвигов).],
      [Как раз в последних пунктах непосредственнее всего представлен тот факт,
        что геодезические линии имеют значение, независимое от выбора системы
        координат, после адъюнкции дифференциальной формы $dif s^2$.],
    )
  ],
)
