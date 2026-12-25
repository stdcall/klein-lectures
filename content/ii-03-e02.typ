#import "main-defs.typ": *

#para[Образование инвариантов у Бельтрами] <ii:beltrami-invariants>#person(
  "Бельтрами",
  4,
  key: <ii:beltrami-invariants>,
) #letter-subpara[Метод вариационного
  исчисления] <ii:beltrami-variational-method>
#source(676)
Одной из старых задач математической физики является перевычисление выражения
$Delta_2 u = (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) + (partial^2 u)/(partial z^2)$
(которое Ламе назвал «вторым
#source(677)
дифференциальным параметром» от $u$) в произвольных криволинейных координатах.
Простейшее предписание для этого дал (обобщая методы Лагранжа) #person(
  "Якоби",
  123,
)Якоби в журнале Крелля т.~36 (1848) в статье: О частном решении уравнения
$Delta_2 u = 0$ (Über eine partikuläre Lösung der Gleichung $Delta_2 u = 0$;
Сочинения II, стр.~193 и след.). Сперва пересчитывают в новых координатах
$dif s^2 = dif x^2 + dif y^2 + dif z^2$, а по нему «первый» дифференциальный
параметр
$Delta_1 u = ((partial u)/(partial x))^2 + ((partial u)/(partial y))^2 + ((partial u)/(partial z))^2$.
К искомой формуле для $Delta_2$ приводит тогда замечание, что интеграл
#next-equation(1)#equation[$
  integral integral integral Delta_1 u dif x dif y dif z,
$] <eq:ii-3-dirichlet-integral>
распространенный по какой-либо области пространства, имеет для нее инвариантный
смысл и что соответственно вариация, образуемая при фиксации граничных значений
#equation[$
  delta integral integral integral Delta_1 u dif x dif y dif z = -2 integral integral integral Delta_2 u delta u dif x dif y dif z
$] <eq:ii-3-dirichlet-variation>
точно так же инвариантна.

#person("Бельтрами", 4)Бельтрами же в 1868 (Об общей теории дифференциальных
параметров. Sulla teoria generale dei parametri differenziali, Memorie di
Bologna (2) VIII = Соч.~II) перенес это предписание на пространство $n$
переменных с произвольно заданным элементом дуги
$dif s^2 = sum_(i,k) a_(i k) dif x_i dif x_k$. Как и раньше, мы обозначаем
определитель, соответствующий $dif s^2$, через $a$, а коэффициенты взаимной
формы через $a^(i k)$. «Первым дифференциальным параметром» функции $u$ тогда
должно быть выражение #equation[$
  Delta_1 u = sum_(i,k) a^(i k) (partial u)/(partial x_i) (partial u)/(partial x_k).
$] <eq:ii-3-beltrami-first-parameter>
Вместо интеграла @eq:ii-3-dirichlet-integral выступает #equation[$
  integral integral dots integral Delta_1 u sqrt(a) dif x_1 dots dif x_n
$] <eq:ii-3-riemannian-dirichlet-integral>
при интегрировании по произвольной $n$-мерной области. Определение «второго
дифференциального параметра» $Delta_2 u$ теперь раскрывается через вариацию
интеграла с граничной фиксацией: #equation[$
  delta integral integral dots integral Delta_1 u sqrt(a) dif x_1 dots dif x_n = \ = -2 integral integral dots integral Delta_2 u delta u sqrt(a) dif x_1 dots dif x_n.
$] <eq:ii-3-riemannian-dirichlet-variation>
#source(678)
Отсюда по правилам вариационного исчисления следует #equation[$
  Delta_2 u = 1/sqrt(a) sum_i (partial lr((sqrt(a) sum_k a^(i k) (partial u)/(partial x_k))))/(partial x_i),
$] <eq:ii-3-laplace-beltrami-operator>
и это выражение само представляет собой инвариант, поскольку получено
инвариантными действиями.

Разъясненный здесь метод образования инвариантов в дальнейшем еще много раз
покажет свои преимущества.

Мы хотим при этом тут же подчеркнуть, что иррациональность $sqrt(a)$ в
$Delta_2 u$ только кажущаяся, исчезающая сама собой после выполнения указанных в
@eq:ii-3-laplace-beltrami-operator дифференцирований. — Можно, кстати, как это и
сделал сам #person("Бельтрами", 4)Бельтрами, естественным образом подтвердить
инвариантность @eq:ii-3-laplace-beltrami-operator по отношению к произвольным
преобразованиям координат посредством прямого нахождения производных.
Характерное преобразование, с помощью интегрирования по частям, диктуемое
вариационным исчислением при переходе от @eq:ii-3-riemannian-dirichlet-variation
к @eq:ii-3-laplace-beltrami-operator, желательно было бы заменить более
непосредственным составлением некоего алгебраического тождества. Такое мы выше в
@ii:lagrangian-equations делали для интеграла наименьшего действия в связи с
эволюцией системы отдельных точечных масс, выполняя переход к «центральному
уравнению» Лагранжа. Однако, кажется, для кратных интегралов, с которыми мы
сейчас и в дальнейшем имеем дело, это еще никем не выполнено.

#letter-subpara[Метод интегральных соотношений] <ii:beltrami-integral-method>
Обобщением только что решенной задачи нахождения второго дифференциального
параметра скалярной функции $u$ является такая, в которой требуется составить
дивергенцию какого-либо произвольно заданного векторного поля в $n$-мерном
пространстве. В отличие от предыдущей главы, где мы оперировали исключительно с
ортогональными координатами, мы должны теперь распознать, подразумевается ли у
компонентов векторов когредиентность или контрагредиентность к $dif x_i$. В
обсужденном выше специальном случае компоненты $(partial u)/(partial x_i)$
контрагредиентны, аналогично можно и в общем случае принять контрагредиентность
неизвестных компонентов, которые мы обозначаем #equation[$
  u_1, u_2, dots, u_n.
$] <eq:ii-3-beltrami-vector-components>
Прежде всего, конечно, их определенной операцией можно превратить в
когредиентные #prime-equation(<eq:ii-3-beltrami-vector-components>)[$
  xi_i = sum_k a^(i k) u_k.
$] <eq:ii-3-beltrami-raised-vector>
#source(679)
Далее, можно и так поступить: Используя определитель Грассмана, строим
инвариант: #equation[$
  dif omega = sqrt(a) mat(delim: "|", xi_1, dots, xi_n; dif^((1)) x_1, dots, dif^((1)) x_n; dots.v, dots.down, dots.v; dif^((n-1)) x_1, dots, dif^((n-1)) x_n)
$] <eq:ii-3-beltrami-flux-form>
(где $dif^((1)) dots dif^((n-1))$ означают $(n-1)$ каких-либо когредиентных
дифференциалов). Отсюда снова образуем на каком-либо $(n-1)$-мерном многообразии
интегральный инвариант: #equation[$
  integral integral dots integral dif omega.
$] <eq:ii-3-beltrami-flux-integral>
Конкретно, это многообразие считаем ниже замкнутым в том смысле, что оно
ограничивает определенную $n$-мерную область. Тогда можно преобразовать
@eq:ii-3-beltrami-flux-integral в $n$-кратный интеграл по этой области, который
при обычной записи в пространственных дифференциалах имеет следующий вид:
#equation[$
  integral integral dots integral lr(((partial (sqrt(a) xi_1))/(partial x_1) + dots + (partial (sqrt(a) xi_n))/(partial x_n))) dif x_1 dif x_2 dots dif x_n.
$] <eq:ii-3-beltrami-divergence-integral>
Остается внести в числитель и знаменатель $sqrt(a)$ для выделения локального
инварианта #equation[$
  ((partial (sqrt(a) xi_1))/(partial x_1) + dots + (partial (sqrt(a) xi_n))/(partial x_n))/sqrt(a).
$] <eq:ii-3-beltrami-divergence>
_Его надо считать дивергенцией нашего векторного поля
@eq:ii-3-beltrami-vector-components, поскольку он имеет такой смысл в случае
прямоугольных координат._

Весь этот расчет, насколько мне известно, дал впервые #person(
  "Бельтрами",
  4,
)Бельтрами, конечно, применяясь к специальному случаю $n = 3$ в соответствующем
геометрическом оформлении. Желательно посмотреть его «Исследования по кинематике
жидкостей», часть I («Ricerche sulla cinematica dei fluidi», I. Memoria di
Bologna (3), I, 1871 = Соч.~II).
