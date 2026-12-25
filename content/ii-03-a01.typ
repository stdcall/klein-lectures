#import "main-defs.typ": *

#para[Введение лагранжевых уравнений с их группой
  $G_infinity$] <ii:lagrangian-equations>
#source(621)
Перечислим кратко главные пункты, от которых зависят наши построения. Где
указано, пользуемся уже современной терминологией, не ограничиваясь, вообще
говоря, расчетами самого Лагранжа.
#enum(
  numbering: "1.",
  [Общие лагранжевы уравнения относятся к системам каких-либо точечных масс
    #next-equation(1)#equation[$
      m_i; quad x_i, y_i, z_i
    $] <eq:ii-3-point-masses>
    #source(622)
    с возможными связями в виде каких-либо «условных равенств» #equation[$
      Phi = 0, quad Psi = 0, dots
    $] <eq:ii-3-holonomic-constraints>
    такого рода, что переменные $x_i, y_i, z_i$ внутри интересующей нас области
    представляются регулярными аналитическими функциями $n$ независимых
    параметров #equation[$ q_1 dots q_n. $] <eq:ii-3-generalized-coordinates>
    На каждую отдельную точку @eq:ii-3-point-masses пусть действует сила с
    компонентами $X_i, Y_i, Z_i$; разыскиваются дифференциальные уравнения,
    которым при таких условиях должны удовлетворять $q_1 dots q_n$ как функции
    времени $t$.],
  [Для составления формул, данных #person("Лагранж", 57)Лагранжем, как известно,
    требуется, с одной стороны, выразить _живую силу_ системы #equation[$
      T = 1/2 sum_i m_i (dot(x)_i^2 + dot(y)_i^2 + dot(z)_i^2)
    $] <eq:ii-3-kinetic-energy>
    через $q_alpha, dot(q)_alpha$, с другой стороны, _работу_, которую совершают
    силы при виртуальном смещении точек приложения, именно, #equation[$
      delta A = sum_i (X_i delta x_i + Y_i delta y_i + Z_i delta z_i)
    $] <eq:ii-3-virtual-work>
    надо представить как $sum_alpha P_alpha delta q_alpha$. Уравнения движения
    выглядят тогда просто: #equation[$
      dif/(dif t) lr(( (partial T)/(partial dot(q)_alpha) )) - (partial T)/(partial q_alpha) - P_alpha = 0.
    $] <eq:ii-3-lagrange-equations>
  ],
  [Чтобы оценить исключительную важность этих уравнений, нужно еще себе уяснить
    (что у самого Лагранжа примечательным образом присутствует только где-то на
    заднем плане, но благодаря позднейшим добавлениям более или менее известно),
    что формулы, выражающие $x_i, y_i, z_i$ через $q_alpha$, наряду с $q_alpha$
    вполне могут содержать и время $t$ (как, в частности, обязательно
    происходит, если условные равенства @eq:ii-3-holonomic-constraints со своей
    стороны уже содержат $t$)#note[Со всеми этими указаниями текста полезно
      сравнить вводную статью тома 4 (Механика) Мат. энциклопедии: A.~Voß, Die
      Prinzipien der rationellen Mechanik.]. Правда, при расчете $delta A$ время
    $t$ не входит в число варьирующих переменных, так что надо писать как всегда
    #equation[$
      delta A = sum_alpha P_alpha delta q_alpha.
    $] <eq:ii-3-generalized-virtual-work>
    Но, естественно, эта зависимость от $t$ сказывается при расчете $T$ по
    полным производным $dot(x)_i, dot(y)_i, dot(z)_i$. Вообще говоря, в
    результате расчета функция $T$ поэтому предстает в форме: #equation[$
      T = 1/2 sum_(alpha,beta) a_(alpha beta) dot(q)_alpha dot(q)_beta + sum_alpha b_alpha dot(q)_alpha
    $] <eq:ii-3-rheonomic-kinetic-energy>
    #source(623)
    (под $a_(alpha beta), b_alpha$ понимаются функции от $q_alpha$ и $t$).
    Наряду с членом, квадратичным по $dot(q)$, выступает, следовательно,
    линейный член#note[Вообще говоря, в @eq:ii-3-rheonomic-kinetic-energy должен
      еще присутствовать член, совсем не зависящий от $dot(q)$. Но производные
      от него в @eq:ii-3-lagrange-equations практически можно сразу включить в
      $P_alpha$. Так появляются, например, центробежные силы. — _Прим. перев._],
    который при раскрытии уравнения @eq:ii-3-lagrange-equations доставляет нам
    дополнительные слагаемые, обычно связываемые с именами астронома Клеро
    (1742) или инженера #person("Кориолис", 53)Кориолиса (Coriolis 1832).],
  [Доказательство уравнений @eq:ii-3-lagrange-equations достигается достаточно
    естественно непосредственным перерасчетом уравнений движения, выписанных
    первоначально в терминах $x, y, z$. Но вместо этого пользуются по большей
    части вариационным принципом, который мы для этого здесь сформулируем,
    именно как требование #equation[$
      overline(underline(integral)) (delta T + delta A) dif t = 0,
    $] <eq:ii-3-hamilton-dalembert>
    когда внутри интервала интегрирования $q_alpha$ произвольно варьируются, а
    на границах их значения фиксированы#note[Исчезновение вариации на пределах
      интегрирования снова отмечается поперечными штрихами при знаке
      интеграла.].

    В самом деле, нам надлежит только в члене #equation[$
      overline(underline(integral)) delta T dif t = overline(underline(integral)) lr((sum_alpha lr(( (partial T)/(partial q_alpha) delta q_alpha )) + sum_alpha lr(( (partial T)/(partial dot(q)_alpha) delta dot(q)_alpha )))) dif t
    $] <eq:ii-3-kinetic-variation>
    преобразовать второй компонент известным путем интегрирования по частям и
    привлечь определение $delta A$ из @eq:ii-3-generalized-virtual-work, чтобы
    получить на основании @eq:ii-3-hamilton-dalembert формулу #equation[$
      overline(underline(integral)) lr([sum_alpha lr(( (partial T)/(partial q_alpha) - dif/(dif t) lr(( (partial T)/(partial dot(q)_alpha) )) + P_alpha )) delta q_alpha]) dif t = 0,
    $] <eq:ii-3-integrated-lagrange-variation>
    которая непосредственно приводит к уравнениям @eq:ii-3-lagrange-equations.],
  [Поинтересуемся здесь, в каком смысле комплекс лагранжевых уравнений
    @eq:ii-3-lagrange-equations инвариантен по отношению к произвольным
    преобразованиям параметров $q_alpha$, точнее, по отношению к группе
    $G_infinity$ всех аналитических подстановок, регулярных в данной области:
    #equation[$
      q_1 & = phi_1 lr((q'_1 dots q'_n, t')) \
          & dots \
      q_n & = phi_n lr((q'_1 dots q'_n, t')) \
        t & = t'.
    $] <eq:ii-3-rheonomic-coordinate-transform>
    #source(624)
    Вариационный принцип дает на это точный ответ. При нашей постановке вопроса
    в число сразу задаваемых и поэтому инвариантных величин попадают $T$ с
    $delta T$, с другой стороны и $delta A$. Следовательно, в той же степени
    инвариантно и подынтегральное выражение
    @eq:ii-3-integrated-lagrange-variation, т.~е. #equation[$
      sum_alpha lr(( (partial T)/(partial q_alpha) - dif/(dif t) lr(( (partial T)/(partial dot(q)_alpha) )) + P_alpha )) delta q_alpha.
    $] <eq:ii-3-lagrange-covector>
    Левые части уравнений @eq:ii-3-lagrange-equations — не что иное, как взятые
    с обратным знаком коэффициенты при $delta q_alpha$ в вышеприведенном
    инварианте. Набор самих $delta q_alpha$ по аналогии с прежними
    рассмотрениями мы называем _вектором_. Коэффициенты же при $delta q_alpha$
    составляют в таком случае _контрагредиентный_ вектор, и инвариантность
    нашего комплекса уравнений проявляется просто в требовании _тождественного
    исчезновения некоторого контрагредиентного вектора_.],
  [Наше рассуждение удается сделать независимым от, может быть, не вполне
    прозрачного интегрирования по частям. Это достигается, если член,
    отбрасываемый при интегрировании по частям, оставить под знаком интеграла,
    именно вместо @eq:ii-3-lagrange-covector просто написать: #equation[$
      delta T - dif/(dif t) lr((sum_alpha (partial T)/(partial dot(q)_alpha) delta q_alpha)) + sum_alpha P_alpha delta q_alpha
    $] <eq:ii-3-lagrange-central-identity>
    (это совпадает с @eq:ii-3-lagrange-covector, поскольку
    $delta dot(q)_alpha = delta (dif q_alpha)/(dif t) = (dif delta q_alpha)/(dif t)$).

    Выражение @eq:ii-3-lagrange-central-identity инвариантно, потому что
    составлено из заведомых инвариантов группы
    @eq:ii-3-rheonomic-coordinate-transform.

    Мы примыкаем точно к тому образу действий, с помощью которого сам #person(
      "Лагранж",
      57,
    )Лагранж в своей Аналитической механике. I, третье издание, с.
    326#note[Собр. соч., т.~XI.], приходит к своим общим уравнениям, исходя из
    принципа виртуальных перемещений, без использования вариационного
    исчисления. В самом деле, (я сохраняю при этом наши обозначения) уравнение,
    даваемое вышеназванным принципом, #equation[$
      sum_i lr(( (X_i - m_i dot.double(x)_i) delta x_i + (Y_i - m_i dot.double(y)_i) delta y_i + (Z_i - m_i dot.double(z)_i) delta z_i )) = 0
    $] <eq:ii-3-dalembert-principle>
    непосредственно преобразуется в следующее: #equation[$
      sum_i (X_i delta x_i + Y_i delta y_i + Z_i delta z_i) - dif/(dif t) lr((sum_i m_i (dot(x)_i delta x_i + dot(y)_i delta y_i + dot(z)_i delta z_i))) + \ + delta sum_i lr((m_i/2 (dot(x)_i^2 + dot(y)_i^2 + dot(z)_i^2))) = 0,
    $] <eq:ii-3-lagrange-central-equation>
    #source(625)
    где теперь левая часть очевидным образом соответствует
    @eq:ii-3-lagrange-central-identity. Господин #person("Гойн", 35)Гойн (Heun),
    которому мы так много обязаны в понимании аналитической механики Лагранжа,
    говорит, что переход от @eq:ii-3-dalembert-principle к
    @eq:ii-3-lagrange-central-equation порождает _центральное уравнение
    Лагранжа_#note[Ср., например, Мат. энциклопедию IV, 11, стр. 447.].
    Одновременно он облек идейное содержание @eq:ii-3-lagrange-central-equation
    в следующую выразительную форму: виртуальная работа сил, приложенных к
    системе, равна скорости изменения «виртуального действия», уменьшенной на
    виртуальное изменение живой силы.],
)
