#import "main-defs.typ": *

#subpara(note-ref: [#metadata(
    "page",
  ) <ii:call-03-04>@ii:note-03-04[#super[\*]]])[Уравнения геодезических линий и
  связанные с ними инварианты] <ii:riemannian-geodesic-equations>
#source(657)
В нашем изложении разработок #person("Риман", 90)Римана для $n = 2$ мы уже по
существу все подготовили, чтобы далее построения для произвольного $n$ могли
развиваться беспрепятственно.

Опять вместо самих геодезических линий (представляющих собой объект чисто
геометрического исследования) рассматриваем прежде всего определяющие их
уравнения движения материальной точки в пространстве $R_n$, характеризующемся
элементом дуги $dif s$, без участия сил.
#source(658)
Соответственно имеем вариационную задачу #equation[$
  delta overline(underline(integral)) lr(((dif s)/(dif t)))^2 dif t = delta overline(underline(integral)) (sum_(i,k) a_(i k) dif x_i dif x_k)/(dif t^2) dif t = 0
$] <eq:ii-3-riemannian-energy-action>
и находим (смотри весь @ii:surface-geodesic-equations[§2 предыдущего раздела]),
что с произвольными $delta x_k$ должен обращаться в нуль инвариант #equation[$
  2 dif lr((sum_(i,k) a_(i k) dif x_i delta x_k)) - delta sum_(i,k) a_(i k) dif x_i dif x_k.
$] <eq:ii-3-general-central-invariant>
Появляющиеся сперва при раскрытии этого выражения члены с $dif delta$ взаимно
уничтожаются; следовательно, остается совокупность линейных по $delta x_r$
членов, которую мы вслед за #person("Липшиц", 65)Липшицем обозначаем следующим
образом: #equation[$
  2 sum_r Psi_r lr((dif, dif)) delta x_r.
$] <eq:ii-3-geodesic-covector-invariant>
Здесь $Psi_r$ составляются из $dif x, dif^2 x$: #equation[$
  Psi_r lr((dif, dif)) = sum_i a_(i r) dif^2 x_i + sum_(i,k) 1/2 lr(( (partial a_(i r))/(partial x_k) + (partial a_(k r))/(partial x_i) - (partial a_(i k))/(partial x_r) )) dif x_i dif x_k.
$] <eq:ii-3-geodesic-covector-components>
Итак, получаем уравнения движения и с ними определение траекторий материальной
точки без приложения силы: #equation[$
  Psi_r lr((dif, dif)) = 0.
$] <eq:ii-3-geodesic-covector-zero>
Одновременно из инвариантности @eq:ii-3-geodesic-covector-invariant следует, что
выражения $Psi_r lr((dif, dif))$ в совокупности представляют _контрагредиентный_
вектор.

Мы получим и _когредиентный_ вектор, если умножим $Psi_r$ на коэффициенты
$a^(r s)$ реципрокной квадратичной формы и сложим результаты. Компоненты этого
вектора таковы: #equation[$
  D x_s = dif^2 x_s + sum_(i,k,r) a^(r s)/2 lr(( (partial a_(i r))/(partial x_k) + (partial a_(k r))/(partial x_i) - (partial a_(i k))/(partial x_r) )) dif x_i dif x_k.
$] <eq:ii-3-covariant-acceleration>
Следовательно, характер вектора имеет набор не самих $dif^2 x_s$
непосредственно, а только дополненных вышеуказанным образом.

Ясно также, что предыдущие утверждения распространяются на несколько обобщенные
в сравнении с $Psi_r lr((dif, dif))$ выражения #equation[$
  Psi_r lr((dif, delta)) = sum_i a_(i r) dif delta x_i + sum_(i,k) 1/2 lr(( (partial a_(i r))/(partial x_k) + (partial a_(k r))/(partial x_i) - (partial a_(i k))/(partial x_r) )) dif x_i delta x_k.
$] <eq:ii-3-polarized-covariant-acceleration>
#source(659)
Постоянно встречающиеся у нас комбинации первых частных производных от
$a_(i k)$: #equation[$
  1/2 lr(( (partial a_(i r))/(partial x_k) + (partial a_(k r))/(partial x_i) - (partial a_(i k))/(partial x_r) )) quad "или" \ sum_s a^(r s)/2 lr(( (partial a_(i s))/(partial x_k) + (partial a_(k s))/(partial x_i) - (partial a_(i k))/(partial x_s) ))
$] <eq:ii-3-christoffel-definitions>
представляются привычными каждому, кто занимался подобными проблемами. Сперва
это были #person("Риман", 90)Риман, #person("Кристоффель", 55)Кристоффель и
#person("Липшиц", 65)Липшиц. Каждый из них вводил для них особенные сокращения.
Тенденция к унификации привела к тому, что в литературе нашли широкое
распространение только сокращения, выбранные Кристоффелем #equation[$
  binom(i k, r) quad "или" quad vec(delim: "{", i k, r),
$] <eq:ii-3-christoffel-symbols>
которые и называются _символами Кристоффеля первого_ или _второго рода_#note[В
  современных руководствах часто пишут букву $Gamma$ вместо скобок. — _Прим.
  ред._]. Они сами собой напрашиваются в теории геодезических линий. Исходный
для них инвариант @eq:ii-3-general-central-invariant можно было бы выписать из
чисто формальных соображений как простейший требуемого вида, без обращения к
вариационной задаче.
