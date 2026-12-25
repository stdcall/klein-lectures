#import "main-defs.typ": *

#para[Липшиц и Кристоффель: образование инвариантов дифференцированием и
  исключением, в частности, «контрагредиентным
  дифференцированием»] <ii:covariant-differentiation>#person(
  "Липшиц",
  65,
  key: <ii:covariant-differentiation>,
)
#source(679)
Методы построения инвариантов, обсуждавшиеся в предыдущем параграфе, можно
назвать «трансцендентными» в том смысле, что при их
#source(680)
обосновании используется не только дифференцирование, но также интегрирование.
Напротив, сейчас мы вернемся к элементарному подходу, который в
@ii:riemannian-manifolds уже привел нас к фундаментальному инварианту $[Omega]$
(форма, входящая в риманову кривизну) и основные идеи которого можно в основном
представить так:

«Пусть речь идет об образовании таких инвариантов, которые, если вообще содержат
дифференциалы от $x_i$, то лишь первые. Если мы имеем уже такой инвариант $J$,
то, естественно, $delta J$ или $delta delta J, dots$ или всякие комбинации таких
выражений сами тоже инвариантны. Если такая комбинация содержит вторые, но не
более высокие дифференциалы от $x_i$, таковые можно устранять вычитанием
подходящих сумм инвариантов, встречающихся в теории геодезических линий, отчего
тогда снова получается инвариант с одними первыми дифференциалами».

Так способ Липшица был изложен в журнале Крелля 72, с.~16–17 (1870), и он был
применен в первую очередь для возможно более непосредственного расчета
квадрилинейного инварианта $Psi(dif' x, delta' x, dif x, delta x)$, из которого
получается наше $[Omega]$, если подставить $dif' x = dif x, delta' x = delta x$.
#person("Липшиц", 65)Липшиц там продолжает: «На том же принципе основан метод
господина #person("Кристоффель", 55)Кристоффеля (Журнал Крелля 70, S.~57, 1869)
для того, чтобы из ковариантной с $f(x)$ полилинейной формы
$ F(dif^((1)) x, dif^((2)) x, dots, dif^((n)) x) $
получить форму со сходными свойствами, но с численностью системы
дифференцирования на единицу больше».

Упоминаемый метод надо здесь изложить, потому что он оказывается
основополагающим для собственных построений #person("Риччи", 91)Риччи, который
выдвигает его на передний план в своем Calcolo assoluto и называет
«ковариантным» дифференцированием; мы сами, соответственно установившемуся у нас
словоупотреблению, скорее, можем говорить о контрагредиентном
дифференцировании#note[Терминология Риччи сейчас укоренилась почти всюду. Ср.
  @ii:covariant-terminology[терминологическое примечание в разделе C]. При
  $a_(i k) = "const"$, т.~е. для евклидовых пространств, ковариантное
  дифференцирование переходит в обычное. — _Прим.
  ред._] <ii:covariant-differentiation-terminology>.

Начнем с простейшего примера. Пусть дано выражение Пфаффа #equation[$
  sum_i u_i dif x_i
$] <eq:ii-3-pfaffian-covariant-derivative-base>
(т.~е. в сущности поле контрагредиентных векторов $u_1 dots u_n$) и этим оно
само собой принимается за одну из основных форм в ряду инвариантов,
#source(681)
выписываемых нами ниже. Образуем $delta(sum_i u_i dif x_i)$ и раскрываем
следующим образом: #equation[$
  delta lr((sum_i u_i dif x_i)) = sum_(i,k) (partial u_i)/(partial x_k) dif x_i delta x_k + sum_r u_r delta dif x_r.
$] <eq:ii-3-pfaffian-ordinary-differential>
С другой стороны, в @ii:riemannian-geodesic-equations[теории геодезических
  линий] мы составили когредиентный вектор:
$ delta dif x_r + sum_(i,k) vec(delim: "{", i k, r) dif x_i delta x_k $
(выражение в скобках понимается как известный символ Кристоффеля второго рода).
Комбинирование дает следующий инвариант: #equation[$
  sum_r u_r delta dif x_r + sum_(i,k,r) vec(delim: "{", i k, r) u_r dif x_i delta x_k.
$] <eq:ii-3-pfaffian-connection-correction>
Вычитаем @eq:ii-3-pfaffian-connection-correction из
@eq:ii-3-pfaffian-ordinary-differential и получаем в качестве еще одного
инварианта, содержащего уже только первые дифференциалы, билинейную форму:
#equation[$
  sum_(i,k) lr([ (partial u_i)/(partial x_k) - sum_r vec(delim: "{", i k, r) u_r ]) dif x_i delta x_k,
$] <eq:ii-3-pfaffian-covariant-derivative>
которую сокращенно будем обозначать #prime-equation(
  <eq:ii-3-pfaffian-covariant-derivative>,
)[$
  (delta) lr((sum_i u_i dif x_i)).
$] <eq:ii-3-pfaffian-covariant-derivative-notation>
Это был, как мы указали, простейший пример; принцип же выкладок сохраняется и
при замене линейной формы @eq:ii-3-pfaffian-covariant-derivative-base на любую
мультилинейную. Так, положим в основу билинейную форму #equation[$
  sum_(i,k) u_(i k) dif x_i dif' x_k.
$] <eq:ii-3-bilinear-covariant-derivative-base>
Сперва при этом непосредственно выводится инвариант: #equation[$
  delta lr((sum_(i,k) u_(i k) dif x_i dif' x_k)) = sum_(i,k,l) (partial u_(i k))/(partial x_l) dif x_i dif' x_k delta x_l + \ + sum_(r,k) u_(r k) dif' x_k delta dif x_r + sum_(i,s) u_(i s) dif x_i delta dif' x_s,
$] <eq:ii-3-bilinear-ordinary-differential>
#source(682)
а затем комбинируем инварианты из теории геодезических линий: #equation[$
  sum_(r,k) u_(r k) dif' x_k lr((delta dif x_r + sum_(i,l) vec(delim: "{", i l, r) dif x_i delta x_l)) \ #text[или] \ sum_(i,s) u_(i s) dif x_i lr((delta dif' x_s + sum_(k,l) vec(delim: "{", l k, s) dif' x_k delta x_l)).
$] <eq:ii-3-bilinear-connection-corrections>
Вычтя из @eq:ii-3-bilinear-ordinary-differential оба выражения
@eq:ii-3-bilinear-connection-corrections, находим трилинейный инвариант
#equation[$
  sum_(i,k,l) lr(( (partial u_(i k))/(partial x_l) - sum_r vec(delim: "{", i l, r) u_(r k) - sum_s vec(delim: "{", l k, s) u_(i s) )) dif x_i dif' x_k delta x_l
$] <eq:ii-3-bilinear-covariant-derivative>
и так далее.

Ничто, конечно, не препятствует отождествлять в этих формулах между собой
различные наборы дифференциалов $dif x_i, dif' x_i, dots$ и таким образом
переходить к дифференциальным формам более высокой алгебраической степени по
отдельным наборам дифференциалов. И, наоборот, имеющиеся инварианты высокой
степени всегда можно подходящим полярным процессом заменять на мультилинейные
формы от различных наборов $dif x_i, dif' x_i, dots$

В качестве отдельных выводов можно дать следующие:

+ Контрагредиентная производная самого $dif s^2$ или его поляры
  $ sum_(i,k) a_(i k) dif x_i dif' x_k $
  тождественно равна нулю (Ricci, #person("Леви-Чивита", 62)Levi-Civita, Math.
  Ann. 54, S.~138).
+ Если в @eq:ii-3-pfaffian-covariant-derivative вместо $dif x_i, delta x_k$
  подставить когредиентные им $a^(i k)$, получается #equation[$
    sum_(i,k) lr([ (partial u_i)/(partial x_k) - sum_r vec(delim: "{", i k, r) u_r ]) a^(i k),
  $] <eq:ii-3-rational-vector-divergence>
  а это рациональная форма дивергенции векторного поля $u$ (которая выше,
  @eq:ii-3-beltrami-divergence, была выведена в иррациональной форме); ср. Math.
  Ann. 54, S.~195.
+ Чтобы получить коэффициенты $(i k,r s)$ формы, определяющей риманову кривизну,
  требуется несколько обходной путь, и лучше заглянуть в конец выкладок. Именно,
  инвариант Липшица $Psi$, который мы упоминали выше, связан подстановкой
  $sum_p a^(i p) u_p$ вместо $dif' x_i$ с другим инвариантом: #equation[$
    sum_(i,k,r,s,p) (i k,r s) a^(i p) u_p delta' x_k dif x_r delta x_s.
  $] <eq:ii-3-curvature-covector-contraction>
  #source(683)
  Трилинейная форма по $delta' x, dif x, delta x$, связанная с этим инвариантом
  перестановкой аргументов и числовым множителем, возникает из
  $sum_i u_i dif x_i$, когда образуем разность #equation[$
    (delta)(delta') lr((sum_i u_i dif x_i)) - (delta')(delta) lr((sum_i u_i dif x_i)).
  $] <eq:ii-3-covariant-derivative-commutator>
  С учетом нормировки @eq:ii-3-riemann-curvature-coefficients эта разность равна
  $ -1/2 sum_(i,k,r,s,p) (i r,k s) a^(i p) u_p delta' x_k dif x_r delta x_s. $
  Ср. Math. Ann. 54, S.~143. (Так подход к величинам $(i k,r s)$ видел #person(
    "Эйнштейн",
    119,
  )Эйнштейн в своем сочинении об основах общей теории относительности, Ann. d.
  Phys. 49, 1916).
