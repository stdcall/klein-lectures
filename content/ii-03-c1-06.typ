#import "main-defs.typ": *

#subpara[Расчетная формула для римановой меры
  кривизны] <ii:riemann-curvature-calculation>
#source(661)
Наконец, сошлюсь еще раз на определение римановой меры кривизны
#letter-equation(<eq:ii-3-sectional-curvature>, "")[$
  K_R = -1/2 lr([Omega])/F = -(sum_(i<k,r<s) (i k, r s) p_(i k) p_(r s))/(2 sum_(i<k,r<s) (a_(i r) a_(k s) - a_(i s) a_(k r)) p_(i k) p_(r s))
$] <eq:ii-3-sectional-curvature-expanded>
и приведу рассчитанные значения коэффициентов $(i k, r s)$ в том виде, как их
дает сам Риман (стр. 402 Сочинений, 2-е изд.) в своей Парижской работе на
премию, в таком виде эти формулы есть во многих книгах: #equation[$
  (i k, r s) &= (partial^2 a_(i r))/(partial x_k partial x_s) + (partial^2 a_(k s))/(partial x_i partial x_r) - (partial^2 a_(i s))/(partial x_k partial x_r) - (partial^2 a_(k r))/(partial x_i partial x_s) + \ &+ 2 sum_(t,u) a^(t u) lr((binom(i r, t) binom(k s, u) - binom(i s, t) binom(k r, u))).
$] <eq:ii-3-riemann-curvature-coefficients>
#source(662)
Эти формулы можно по-разному видоизменять, применяя квадратичные тождества
$P = 0$, которые при $n >= 4$ существуют между $p_(i k)$ (@ii:grassmann).
Приведенные выражения $(i k, r s)$ однозначно фиксированы тем, что они как
коэффициенты числителя «нормированы», т.~е. выбраны так, что между тремя
$(i k, r s)$, использующими четыре различных значения индексов, существовало то
же линейное соотношение, как между соответствующими $p_(i k) p_(r s)$. С учетом
этих соотношений, между величинами $(i k, r s)$ оказывается $(n^4 - n^2)/12$
линейно независимых.

Аналогичная формула для компонентов нашего простейшего инварианта направления:
#equation[$
  K_(i k) = 1/(n - 1) lr([sum_r lr((partial/(partial x_r) vec(delim: "{", i k, r) - partial/(partial x_i) vec(delim: "{", k r, r))) + \ + sum_(r,s) lr((vec(delim: "{", i k, r) vec(delim: "{", r s, s) - vec(delim: "{", i r, s) vec(delim: "{", k s, r)))]),
$] <eq:ii-3-normalized-ricci-components>
где под $lr({})$ надо понимать символы #person("Кристоффель", 55)Кристоффеля
второго рода. Выражения этого вида и даже несколько более общие появляются
впервые в работе Кристоффеля.
