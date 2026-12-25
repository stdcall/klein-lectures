#import "main-defs.typ": *

#para[Об аналитическом представлении меры кривизны $K$ при произвольно заданном
  $dif s^2$] <ii:analytic-gaussian-curvature>
#source(639)
После геометрического определения величины $K$ желательно представить ее
аналитически для произвольно заданного
$dif s^2 = E dif u^2 + 2F dif u dif v + G dif v^2$.

Это сделал сам Гаусс, не без труда#note[Ср. #person("Штеккель", 114)Штеккель:
  цит. выше, с. 147.], выведя после довольно длинного расчета следующую формулу
(которая наряду с $E, F, G$ содержит только их первые и вторые производные по
$u$ и $v$): #equation[$
  4(E G - F^2)^2 K & = E(E_v G_v - 2F_u G_v + G_u^2) + \
                   & + F(E_u G_v - E_v G_u - 2E_v F_v + 4F_u F_v - 2G_u F_u) + \
                   & + G(E_u G_u - 2F_v E_u + E_v^2) - \
                   & - 2(E G - F^2)(E_(v v) - 2F_(u v) + G_(u u)).
$] <eq:ii-3-brioschi-curvature>
Чтобы понять закон, по которому составляется это выражение, обратимся опять к
#person("Риман", 90)Риману, — в данном случае к работе на премию, представленной
им в 1861 Парижской академии, но опубликованной как часть его научного наследия
только в 1876 в Собрании сочинений#note[Commentatio mathematica, qua respondere
  tentatur quaestioni ab illustrissima Academia propositae… (Werke, 2 изд., S.
  391–404).]. Там, наряду с другими выкладками, приводятся краткие указания, как
надо формировать аналог $K$ для $dif s^2$, зависящего от $n$
переменных#note[Werke, 2 изд., S. 402, 403.]. Ограничиваясь, прежде всего,
$n = 2$, воспроизводим эти данные в несколько более раскрытом виде.
#enum(
  numbering: "1.",
  [#source(640)
    Подготовка. Прежде чем определять значение $K$ в $O$, необходимо построить
    пучок геодезических линий, исходящих из $O$. Собственно говоря, используется
    только их ход в ближайшей окрестности $O$. Для его прослеживания ссылаемся
    на уравнение @eq:ii-3-expanded-geodesic-equations или соответствующие
    дифференциальные выражения @eq:ii-3-geodesic-differential-covector
    @ii:surface-geodesic-equations[§2]. Построим два вектора с началом в $O$,
    которые обозначаем сокращенно $dif$ и $delta$: этим произвольный вектор,
    исходящий из $O$, представляется как $kappa dif + lambda delta$. Затем мы
    должны ввести поправки к ним, или вторые дифференциалы $dif^2$ и $delta^2$,
    аналогично у нас используется символ $dif delta = delta dif$; тогда поправка
    к вектору $kappa dif + lambda delta$ раскрывается как
    $(kappa dif + lambda delta)^2 = kappa^2 dif^2 + 2 kappa lambda dif delta + lambda^2 delta^2$.
    Эти выражения — и исходные, используемые дальше — следует всегда понимать
    как числители соответствующих производных. В применении, например, к
    какой-нибудь функции двух переменных $t$ и $tau$, приращения $t$ и $tau$
    обозначаем как $dif t$ и $delta tau$, а первые и вторые производные пишем в
    виде
    $
      dif/(dif t), quad delta/(delta tau) quad "и" quad dif^2/(dif t^2), quad dif/(dif t) delta/(delta tau), quad delta^2/(delta tau^2).
    $
    (Аналогичное замечание касательно дифференциальных символов, встречающихся
    под знаком многократного интеграла, мы уже делали в
    @ii:special-relativity[гл.~II].) С таким способом записи приступим к
    дифференциальным уравнениям @eq:ii-3-expanded-geodesic-equations:
    $Psi_u = 0, Psi_v = 0$. Заменяем встречающиеся там
    $dif u, dif v, dif^2 u, dif^2 v$ на
    $
      (kappa dif + lambda delta) u, quad (kappa dif + lambda delta) v, quad (kappa dif + lambda delta)^2 u, quad (kappa dif + lambda delta)^2 v.
    $
    Разделяем члены с $kappa^2$, $kappa lambda$ и $lambda^2$ и приравниваем по
    отдельности коэффициенты при них 0. Получаем 6 уравнений, которые именуем
    следующим сокращенным образом по вполне понятной системе: #equation[$
      0 = Psi_u lr((dif, dif)) &= E dif^2 u + F dif^2 v + (E_u dif u^2 + 2E_v dif u dif v + (2F_v - G_u) dif v^2)/2, \ 0 = Psi_v lr((dif, dif)) &= F dif^2 u + G dif^2 v + ((2F_u - E_v) dif u^2 + 2G_u dif u dif v + G_v dif v^2)/2, \ 0 = Psi_u lr((dif, delta)) &= E dif delta u + F dif delta v + \ &+ (E_u dif u delta u + E_v(dif u delta v + delta u dif v) + (2F_v - G_u) dif v delta v)/2, \ 0 = Psi_v lr((dif, delta)) &= F dif delta u + G dif delta v + dots, \ 0 = Psi_u lr((delta, delta)) &= E delta^2 u + F delta^2 v + \ &+ (E_u delta u^2 + 2E_v delta u delta v + (2F_v - G_u) delta v^2)/2, \ 0 = Psi_v lr((delta, delta)) &= F delta^2 u + dots
    $] <eq:ii-3-polarized-geodesic-equations>
    Этих 6 уравнений достаточно для определения того, что можно назвать
    «ореолом» геодезических траекторий вокруг $O$. Они позволяют выражать 6
    вторых дифференциалов $dif^2 u, dif delta u, delta^2 u, dif^2 v, dots$ через
    4 первых $dif u, delta u, dif v, delta v$.
    #source(641)
    Объединим по два уравнения @eq:ii-3-polarized-geodesic-equations по образцу
    @eq:ii-3-geodesic-virtual-invariant, используя еще третий, произвольно
    вводимый вектор $delta'$. Вместо $Psi_u = 0, Psi_v = 0$ требуем, чтобы сумма
    $Psi_u delta' u + Psi_v delta' v$ (инвариант по отношению к произвольному
    преобразованию координат) исчезла для всех значений $delta' u, delta' v$.
    Используя еще тогда, как в @eq:ii-3-surface-central-equation, замену,
    указанную #person("Лагранж", 57)Лагранжем, получаем вместо
    @eq:ii-3-polarized-geodesic-equations следующие три формулы: #equation[$
      0 &= 2 dif lr((E dif u delta' u + F(dif u delta' v + delta' u dif v) + G dif v delta' v)) - \ &- delta' (E dif u^2 + 2F dif u dif v + G dif v^2), \ 0 &= dif lr((E delta u delta' u + F(delta u delta' v + delta' u delta v) + G delta v delta' v)) + \ &+ delta lr((E dif u delta' u + F(dif u delta' v + delta' u dif v) + G dif v delta' v)) - \ &- delta' (E dif u delta u + F(dif u delta v + delta u dif v) + G dif v delta v), \ 0 &= 2 delta lr((E delta u delta' u + F(delta u delta' v + delta' u delta v) + G delta v delta' v)) - \ &- delta' (E delta u^2 + 2F delta u delta v + G delta v^2).
    $] <eq:ii-3-polarized-central-equations>
    Ради большей обозримости применяем ниже для аргументов и для коэффициентов
    $E, F, G$ обозначения с цифровыми индексами, т.~е. полагаем #equation[$
      dif s^2 = sum_(i,k=1)^2 a_(i k) dif x_i dif x_k.
    $] <eq:ii-3-indexed-surface-metric>
    Тогда вместо @eq:ii-3-polarized-central-equations имеем: #equation[$
      0 &= 2 dif sum_(i,k) a_(i k) dif x_i delta' x_k - delta' sum_(i,k) a_(i k) dif x_i dif x_k, \ 0 &= dif sum_(i,k) a_(i k) delta x_i delta' x_k + delta sum_(i,k) a_(i k) dif x_i delta' x_k - delta' sum_(i,k) a_(i k) dif x_i delta x_k, \ 0 &= 2 delta sum_(i,k) a_(i k) delta x_i delta' x_k - delta' sum_(i,k) a_(i k) delta x_i delta x_k.
    $] <eq:ii-3-indexed-central-equations>
    _В такой форме эти уравнения содержатся в цитированном месте у Римана_ (с
    той разницей, что суммы у него распространены от 1 до $n$, к чему мы
    перейдем только позже).],
  [Решающий шаг.

    #person("Риман", 90)Риман теперь образует из дифференциалов $dif, delta$
    выражение, очевидным образом инвариантное, которое мы далее называем
    $Omega$: #equation[$
      Omega = delta delta sum_(i,k) a_(i k) dif x_i dif x_k - 2 dif delta sum_(i,k) a_(i k) dif x_i delta x_k + dif dif sum_(i,k) a_(i k) delta x_i delta x_k.
    $] <eq:ii-3-riemann-differential-invariant>
    Здесь каждый член надлежит раскрывать чисто формально, учитывая
    перестановочность операций $dif$ и $delta$. Поэтому, например,
    $
      delta delta sum_(i,k) a_(i k) dif x_i dif x_k = delta lr((sum_(i,k) delta a_(i k) dif x_i dif x_k + sum_(i,k) a_(i k)(delta dif x_i dif x_k + dif x_i delta dif x_k))),
    $
    где со своей стороны
    $delta a_(i k) = sum_r (partial a_(i k))/(partial x_r) delta x_r$.

    Как легко видеть, это выражение так образовано, что все члены с _третьими_
    дифференциалами, например, $a_(i k) dif delta delta x_i dot dif x_k$,
    _выпадают_
    #source(642)
    сами собой. Остаются, следовательно, только члены с первыми и вторыми
    дифференциалами
    $ dif x_i, delta x_i, dif^2 x_i, dif delta x_i, delta^2 x_i. $
    Пусть теперь в @eq:ii-3-riemann-differential-invariant вносятся те значения
    вторых дифференциалов, которыми они обладают в силу уравнений
    @eq:ii-3-polarized-geodesic-equations или
    @eq:ii-3-polarized-central-equations, @eq:ii-3-indexed-central-equations.
    После такого пересчета $Omega$ описывается новым выражением, однородным
    второй степени относительно _первых_ дифференциалов $dif x_i$, как и
    $delta x_i$, которое мы будем называть $lr([Omega])$. Легко также
    распознать, что это $lr([Omega])$, ввиду специальной формы самого $Omega$ и
    структуры
    @eq:ii-3-polarized-geodesic-equations–@eq:ii-3-indexed-central-equations,
    приобретает только постоянный множитель, именно, $(kappa nu - lambda mu)^2$,
    когда $dif$ и $delta$ заменяются соответственно на
    $kappa dif + lambda delta, mu dif + nu delta$. Следовательно, $Omega$ или
    $lr([Omega])$ суть _комбинанты_ из $dif$ и $delta$ (см.
    @ii:geometric-meaning). В результате, $lr([Omega])$ должно представляться в
    следующем виде: #equation[$
      lr([Omega]) = lr([-]) (dif x_1 delta x_2 - delta x_1 dif x_2)^2,
    $] <eq:ii-3-riemann-invariant-factorization>
    где величина в квадратных скобках $lr([-])$ зависит неким определенным
    образом только от $a_(i k)$ и их производных по $x$ первого и второго
    порядка.],
  [Этот инвариант $lr([Omega])$ подобен теперь выигрышной карте в руках.

    Именно, мы уже знаем другой инвариант (комбинант) с тем же множителем
    $(dif x_1 delta x_2 - delta x_1 dif x_2)^2$, это квадрат площади
    треугольника, построенного на векторах $dif, delta$. Действительно, формула
    @eq:ii-3-surface-area @ii:gaussian-basic-invariants[§3] при теперешнем
    способе записи гласит#note[Впрочем, чтобы уж полностью следовать собственным
      указаниям Римана, можно то же самое записать и так: #prime-equation(
        <eq:ii-3-indexed-surface-area>,
      )[$
        4 triangle^2 = sum_(i,k) a_(i k) dif x_i dif x_k dot sum_(i,k) a_(i k) delta x_i delta x_k - lr((sum_(i,k) a_(i k) dif x_i delta x_k))^2.
      $] <eq:ii-3-gram-surface-area>
    ] #equation[$
      4 triangle^2 = mat(delim: "|", a_(1 1), a_(1 2); a_(2 1), a_(2 2)) (dif x_1 delta x_2 - delta x_1 dif x_2)^2.
    $] <eq:ii-3-indexed-surface-area>
    Частное от деления @eq:ii-3-riemann-invariant-factorization на
    @eq:ii-3-indexed-surface-area будет, таким образом, инвариантом, не
    зависящим от $dif$ и $delta$. И тут #person("Риман", 90)Риман утверждает,
    что это частное только числовым множителем отличается от гауссовой кривизны,
    точнее, что #equation[$
      K = -lr([Omega])/(8 triangle^2),
    $] <eq:ii-3-riemann-curvature-formula>
    — чем закон составления $K$ должен полностью проясниться.],
)
