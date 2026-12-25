#import "main-defs.typ": *

#para[Динамика точечной массы] <ii:point-mass-dynamics>
#source(609)
Динамику изолированной точечной массы мы развиваем точно так же, как это уже
делалось в @ii:lorentz-applications для электрона, приписав частице скалярную
массу $m$, введя в рассуждения действующую «четырехмерную силу»
$ P_x, P_y, P_z, P_t, $
которая обязана быть когредиентным#note[Относительно этой терминологии ср.
  @ii:covariant-terminology[терминологическое примечание в главе 3]. — _Прим.
  ред._] вектором, и положив #next-equation(
  1,
)#equation[$
  m dot.double(x) = P_x, quad m dot.double(y) = P_y, quad m dot.double(z) = P_z, quad m dot.double(t) = P_t.
$] <eq:ii-2-point-mass-equations>
Поскольку имеет место равенство
$
  dot(x) dot.double(x) + dot(y) dot.double(y) + dot(z) dot.double(z) - c^2 dot(t) dot.double(t) = 0,
$
для компонентов силы всегда должно подразумеваться наложенное на них
соответствующее условие: четырехмерная сила перпендикулярна (в смысле нашего
мероопределения) направляющему вектору данной точечной массы, т.~е. #equation[$
  dot(x) P_x + dot(y) P_y + dot(z) P_z - c^2 dot(t) P_t = 0.
$] <eq:ii-2-mass-force-orthogonality>

Мы тождественно удовлетворим равенству @eq:ii-2-mass-force-orthogonality, если,
опираясь на принцип, действующий для электрона (@ii:lorentz-applications),
введем сейчас чисто формально 6 величин, $X, Y, Z, L, M, N$ как функции
положения $x, y, z, t$ частицы, чтобы было #equation[$
  cases(
    P_x = (M dot(z) - N dot(y)) / c + X dot(t),
    P_y = (N dot(x) - L dot(z)) / c + Y dot(t),
    P_z = (L dot(y) - M dot(x)) / c + Z dot(t),
    P_t = (X dot(x) + Y dot(y) + Z dot(z)) / c^2.
  )
$] <eq:ii-2-generalized-lorentz-force>
В частности, будем говорить о четырехмерном потенциале, если можно, как тогда,
эти 6 величин представить как большой вихрь некоторого
#source(610)
4-вектора. С аргументами $x, y, z, t$ пишем соответствующие формулы по образцу
уже дававшихся в @eq:ii-2-real-potential-fields, именно: #equation[$
  cases(
    X = 1/c (partial q_x)/(partial t) - 1/c (partial q_t)/(partial x) comma quad Y = 1/c (partial q_y)/(partial t) - 1/c (partial q_t)/(partial y) comma,
    Z = 1/c (partial q_z)/(partial t) - 1/c (partial q_t)/(partial z) comma,
    L = (partial q_z)/(partial y) - (partial q_y)/(partial z) comma quad M = (partial q_x)/(partial z) - (partial q_z)/(partial x) comma,
    N = (partial q_y)/(partial x) - (partial q_x)/(partial y).
  )
$] <eq:ii-2-mechanical-potential-fields>
Прежде всего, здесь, кажется, не возникает непременной необходимости подчинять
$q_x, q_y, q_z, q_t$ еще и условиям $square q_i = 0, op("div") q = 0$, как это
было в случае уравнений Максвелла. Но все равно постулаты
@eq:ii-2-generalized-lorentz-force, @eq:ii-2-mechanical-potential-fields, как и
в @ii:lorentz-applications, можно свести к единому «принципу Гамильтона»
#equation[$
  delta overline(underline(integral)) lr(( (c m)/2 (c^2 dot(t)^2 - dot(x)^2 - dot(y)^2 - dot(z)^2) + (dot(t) q_t + dot(x) q_x + dot(y) q_y + dot(z) q_z) )) dif tau = 0
$] <eq:ii-2-mechanical-hamilton-principle>
с примыкающими модификациями, о которых тогда шла речь.

Во всяком случае важнейшее в таких выкладках — это появление семейства 4
координированных уравнений движения @eq:ii-2-point-mass-equations. Если назвать
#equation[$
  m dot(x), quad m dot(y), quad m dot(z), quad m dot(t)
$] <eq:ii-2-four-momentum-components>
_4 компонентами импульса_, то @eq:ii-2-point-mass-equations можно прочесть как 4
импульсных соотношения: #equation[$
  dif(m dot(x)) = P_x dif tau, quad dif(m dot(y)) = P_y dif tau, \ dif(m dot(z)) = P_z dif tau, quad dif(m dot(t)) = P_t dif tau
$] <eq:ii-2-four-momentum-balance>
и видеть в них точное выражение принципа инерции, известного по нашей обычной
механике. Ее 3 импульсным соотношениям соответствуют, естественно, три первых
выписанных равенства; весьма примечательно, что четвертое при предельном
переходе к обычной механике дает непосредственно закон живых сил; тем самым с
другой точки зрения получается то сопряжение этого закона с обычными импульсными
соотношениями, которое уже обсуждалось ранее в @ii:mechanical-integrals.
Проверка расчетом проходит совсем просто. Напишем наше новое (четвертое)
импульсное соотношение следующим образом: #equation[$
  dif lr((m sqrt(1 + (dot(x)^2 + dot(y)^2 + dot(z)^2)/c^2))) = (P_x dif x + P_y dif y + P_z dif z)/c^2 sqrt(1 - (x'^2 + y'^2 + z'^2)/c^2)
$] <eq:ii-2-relativistic-work-balance>
(где $dot(x), dot(y), dot(z)$, как всегда до сих пор, означают
$(dif x)/(dif tau), (dif y)/(dif tau), (dif z)/(dif tau)$, а $x', y', z'$,
напротив, $(dif x)/(dif t), (dif y)/(dif t), (dif z)/(dif t)$; при
преобразовании надо только использовать связь
#source(611)
$dif tau^2 = dif t^2 - (dif x^2 + dif y^2 + dif z^2)/c^2$). Пусть теперь место
квадратных корней займут разложения в ряд, тогда получается: #equation[$
  dif lr(( (m (dot(x)^2 + dot(y)^2 + dot(z)^2))/2 + dots )) = (P_x dif x + P_y dif y + P_z dif z)(1 + dots).
$] <eq:ii-2-work-limit-expansion>
Все члены, обозначенные здесь $dots$, должны исчезнуть при предельном переходе к
$c = infinity$, в то время как $dot(x), dot(y), dot(z)$ совпадут с $x', y', z'$,
так что, действительно, получается обычный закон живых сил #equation[$
  dif lr(( (m (x'^2 + y'^2 + z'^2))/2 )) = P_x dif x + P_y dif y + P_z dif z.
$] <eq:ii-2-classical-work-balance>
Аналогичная координация 3 импульсных соотношений с энергетическим соотношением в
области действия уравнений Максвелла нам уже встречалась в
@ii:orthogonal-maxwell.

Для исторического восприятия механики, однако, получается примечательный вывод.
Два столетия тому назад между картезианами и лейбницианцами бушевал
оживленнейший спор, является ли «количество движения» или «живая сила» более
важным из основных понятий, иными словами, при современном способе выражения,
следует отдавать первенство импульсным соотношениям или энергетическому. Сейчас
мы поняли, что вообще никакого предмета для спора тут не было, что напротив, оба
противника имели в виду одно и то же, только с разных точек зрения.
