#import "main-defs.typ": *

#subpara[Четырехмерный потенциал и основанный на нем вариационный
  принцип] <ii:four-potential>
#source(568)
В непосредственной связи с выкладками предыдущего параграфа стоит введение так
называемого _четырехмерного потенциала_ $q_1,q_2,q_3,q_4$. Поскольку наш
инвариантный двойной интеграл
$ integral integral sum_(i<k) lambda_(i k)(dif x_i dif' x_k-dif' x_i dif x_k), $
взятый по любой замкнутой поверхности, равен 0, то, взятый по ограниченному
куску поверхности, он должен совпадать с каким-то граничным интегралом:
#equation[$
  integral(q_1 dif x_1+q_2 dif x_2+q_3 dif x_3+q_4 dif x_4),
$] <eq:ii-2-potential-integral>
откуда по обобщенной теореме Стокса заключаем, что можно провести связь
#equation[$
  lambda_(i k)=frac(partial q_k, partial x_i)-frac(partial q_i, partial x_k)=op("Rot") q
$] <eq:ii-2-potential-curl>
#source(569)
(и тогда уравнения Максвелла II тождественно выполняются). При этом мы можем, не
меняя $lambda_(i k)$, прибавить к $q_1,dots,q_4$ еще
$frac(partial f, partial x_1)$, $frac(partial f, partial x_2)$,
$frac(partial f, partial x_3)$, $frac(partial f, partial x_4)$, где под $f$
понимается произвольная функция $x$, удовлетворяющая необходимым условиям
однозначности и непрерывности. Тогда подходящим выбором этой функции можно
подчинить $q$ условию, чтобы исчезла большая дивергенция: #equation[$
  frac(partial q_1, partial x_1)+frac(partial q_2, partial x_2)+frac(partial q_3, partial x_3)+frac(partial q_4, partial x_4)=0.
$] <eq:ii-2-lorenz-gauge>
С этим уточнением величины $q$, ввиду инвариантного смысла
@eq:ii-2-potential-curl, носят характер компонентов вектора.

Все это построение, доставляющее значительнейшие формальные упрощения,
присутствует в зародыше уже у самого Максвелла, но сделано полностью явным,
кажется, только в 1898 #person("Лиенар", 64)Лиенард (Liénard) в т. 16 Eclairage
électrique. Можно, конечно, найти его и раньше в несимметричной форме, которой
пользуется Лоренц в №4 своего реферата в Энциклопедии V, 14, когда он пишет
#equation[$
  (X,Y,Z)=-frac(1, c) frac(partial a, partial t)-op("grad") phi, \
  (L,M,N)=op("rot") a,
$] <eq:ii-2-lorentz-potentials>
понимая под $a$ трехмерный «векторный потенциал» $(a_1,a_2,a_3)$, под $phi$
скалярный потенциал (трехмерного пространства). Написав, как принято у нас,
$
  i X=lambda_(1 4),quad i Y=lambda_(2 4),quad i Z=lambda_(3 4), \
  L=lambda_(2 3),quad M=lambda_(3 1),quad N=lambda_(1 2),
$
и заменив $x,y,z,i c t$ соответственно на $x_1,x_2,x_3,x_4$, в итоге мы должны
отождествить: #equation[$
  a_1,a_2,a_3,phi=-q_1,-q_2,-q_3,i q_4 #note[Знаки минус перед $q_1,q_2,q_3$
    возникают из-за того обстоятельства, что Лоренц использует правую систему
    координат $x,y,z$, тогда как мы вслед за Герцем левую.]
$] <eq:ii-2-potential-identification>
и прийти обратно к формулам @eq:ii-2-potential-curl. #person(
  "Минковский",
  73,
)Минковский естественным образом вводит уже эти симметричные формулы, см. его
доклад Геттингенскому математическому обществу в ноябре 1907#note[См.
  @ii:lorentz-history.].

#source(570)
Подставим теперь выражения @eq:ii-2-potential-curl в уравнения Максвелла I.
Получается 4 уравнения: #equation[$
  square q_i-frac(partial op("div") q, partial x_i)=0,
$] <eq:ii-2-potential-equations>
а из них с помощью @eq:ii-2-lorenz-gauge: #equation[$
  square q_i=0.
$] <eq:ii-2-potential-wave>
Этим дифференциальные уравнения электромагнитного поля приведены, вероятно, к
простейшему возможному виду#note[Следует обратить внимание на формальную
  аналогию с формулами @eq:ii-2-electric-wave и @eq:ii-2-magnetic-wave. — _Прим.
  ред._].

Следующий шаг состоит в том, что уравнения Максвелла I
$ sum_k frac(partial lambda_(i k), partial x_k)=0 quad "при" i=1, 2, 3, 4 $
мы собираем в единый _вариационный принцип_. Для этого предписывается
потребовать #equation[$
  delta overline(underline(integral integral integral integral)) sum_(i<k) lambda_(i k)^2 dif x_1 dif x_2 dif x_3 dif x_4=0, #note[Возвращаемся
    к обычному обозначению объема посредством
    $dif x_1 dot dif x_2 dots dif x_n$.]
$] <eq:ii-2-maxwell-action>
куда подставляется
$ lambda_(i k)=frac(partial q_k, partial x_i)-frac(partial q_i, partial x_k), $
а при варьировании подразумевается, что мы придаем конкретно заданным
$q_1 dots q_4$ произвольные приращения $delta q_1 dots delta q_4$ (которые
только на границе должны исчезать, что отмечено горизонтальными штрихами при
знаках интеграла).

В самом деле, найдем вариацию $delta J$ нашего интеграла по обычным правилам:
#equation[$
  delta J=2 overline(underline(integral integral integral integral)) lr([sum_i delta q_i lr((sum_k frac(partial lambda_(i k), partial x_k)))]) dif x_1 dif x_2 dif x_3 dif x_4,
$] <eq:ii-2-maxwell-action-variation>
это тотчас ведет к уравнениям Максвелла I.

Инвариантность уравнений Максвелла по отношению к преобразованиям Лоренца
обнаруживается здесь очень просто, поскольку $sum_(i<k) lambda_(i k)^2$
#source(571)
является скаляром по отношению к этим преобразованиям. Дифференциальная
зависимость между уравнениями
$
  sum_i frac(partial, partial x_i) lr((sum_k frac(partial lambda_(i k), partial x_k)))=0
$
также выявляется по ходу дела. Действительно, $lambda_(i k)$ остаются
неизменными, если к $q_i$ прибавить какие-нибудь $frac(partial f, partial x_i)$.
Подставив в соответствии с этим в вариацию @eq:ii-2-maxwell-action-variation
вместо $delta q_i$ значения $frac(partial delta f, partial x_i)$. Мы должны
получить тождество:
$
  2 overline(underline(integral integral integral integral)) lr([sum_i frac(partial delta f, partial x_i) lr((sum_k frac(partial lambda_(i k), partial x_k)))]) dif x_1 dif x_2 dif x_3 dif x_4=0;
$
но его преобразование интегрированием по частям дает для произвольного $delta f$
$
  2 overline(underline(integral integral integral integral)) delta f lr([sum_i frac(partial, partial x_i) lr((sum_k frac(partial lambda_(i k), partial x_k)))]) dif x_1 dif x_2 dif x_3 dif x_4=0
$
с явно выступающей указанной зависимостью.

Интересно сравнить этот полностью симметричный принцип с тем несимметричным,
который мы давали в @i:maccullagh-essay[т.~1, гл.~V] по #person(
  "Мак-Куллаг",
  68,
)Мак-Куллагу. К той форме, оказывается, можно перейти, положив в наших
теперешних выкладках лишь $q_4=0$ (что само по себе не уменьшает общности, но
ограничивает дело использованием только вариаций
$delta q_1,delta q_2,delta q_3$). При этом четвертое уравнение системы I
надлежит задать отдельно как начальное условие#ed-note[Если положить $q_4=0$ до
  варьирования, останутся только три уравнения. Обозначим их левые части и левую
  часть четвёртого через $A_i = sum_k (partial lambda_(i k))/(partial x_k)$. В
  силу выведенного выше тождества из $A_1=A_2=A_3=0$ следует
  $(partial A_4)/(partial x_4)=0$. Поэтому достаточно потребовать $A_4=0$ в
  начальный момент.].

Вариационные принципы всегда особенно полезны, когда дело доходит до замены
переменных. Это свойство мы хотим здесь использовать для проверки инвариантности
уравнений Максвелла при наиболее общем конформном преобразовании $x_1,dots,x_4$,
иначе говоря, по всей группе $G_(1 5)$, действие которой сводится к #equation[$
  (dif x_1^2+dots+dif x_4^2)=rho^2(dif y_1^2+dots+dif y_4^2) quad (rho!=0).
$] <eq:ii-2-conformal-metric>
Для доказательства надо просто обосновать, что вариационный принцип
@eq:ii-2-maxwell-action:
$
  delta overline(underline(integral integral integral integral)) sum_(i<k) lambda_(i k)^2 dot dif x_1 dif x_2 dif x_3 dif x_4=0
$
сохраняет силу при произвольном конформном преобразовании.

Пусть, как в @eq:ii-2-point-transform,
$ x_i=phi_i lr((y_1,y_2,y_3,y_4)). $
#source(572)
Тогда сначала можно, как в свое время объяснил #person("Якоби", 123)Якоби, а мы
в @eq:ii-2-world-integral, @eq:ii-2-world-integral-transform использованием
грассманова способа записи дифференциалов сделали еще нагляднее, заменить
#equation[$
  dif x_1 dot dif x_2 dot dif x_3 dot dif x_4 quad "на" quad D dot dif y_1 dot dif y_2 dot dif y_3 dot dif y_4,
$] <eq:ii-2-volume-jacobian>
понимая под $D$ функциональный определитель
$ D=frac(partial(phi_1 dots phi_4), partial(y_1 dots y_4)). $
Остается исследовать, как заменяется
$
  sum_(i<k) lambda_(i k)^2=sum_(i<k) lr((frac(partial q_k, partial x_i)-frac(partial q_i, partial x_k)))^2.
$
Сперва у нас имеются для $dif x_i$ однородные линейные подстановки: #equation[$
  dif x_i=frac(partial phi_i, partial y_1) dif y_1+dots+frac(partial phi_i, partial y_4) dif y_4
$] <eq:ii-2-differential-jacobian>
(определитель которых — это как раз функциональный определитель $D$). Операторы
$frac(partial, partial x_1),dots,frac(partial, partial x_4)$ и точно так же
величины $q_i$, естественно, ведут себя контрагредиентно к $dif x_i$ (последнее
верно потому, что сумма $q_1 dif x_1+dots+q_4 dif x_4$ должна быть инвариантна).
Имеем, например (отмечая преобразованное $q$ горизонтальной чертой): #equation[$
  overline(q)_i=frac(partial phi_1, partial y_i)q_1+dots+frac(partial phi_4, partial y_i)q_4.
$] <eq:ii-2-potential-transform>
Дело сводится к тому, чтобы рассчитать преобразованные $lambda$, именно,
#equation[$
  overline(lambda)_(i k)=frac(partial overline(q)_k, partial y_i)-frac(partial overline(q)_i, partial y_k).
$] <eq:ii-2-curl-transform>
Можно было бы сперва подумать, что в дальнейшие формулы войдут вторые
производные от $phi$ по $y$. Но расчет показывает, что соответствующие члены как
раз и уничтожаются. Все происходит, как если бы коэффициенты линейных
подстановок @eq:ii-2-differential-jacobian, @eq:ii-2-potential-transform были
постоянны. В этом
#source(573)
смысле мы, как раньше, находимся в рамках элементарной теории инвариантов:
$lambda_(i k)$ ведет себя, как определители из элементов двух строк,
контрагредиентных к $dif x$.

Мы находимся даже в области ортогональных подстановок с той только разницей, что
$sum dif x_i^2$ в силу @eq:ii-2-conformal-metric переводится не в
$sum dif y_i^2$, а в $rho^2 sum dif y_i^2$. Несложные выкладки показывают, что
определитель подстановки $D$ сейчас равен не $plus.minus 1$, а
$plus.minus rho^4$ и что с другой стороны $sum lambda_(i k)^2$ переходит в
$sum overline(lambda)_(i k)^2:rho^4$. Следовательно, обе степени $rho$ под
знаком интеграла как раз взаимно сокращаются, и интеграл остается неизменным с
точностью до возможного обращения знака. Но и это обращение знака останется без
последствий, когда мы приравняем вариацию интеграла 0. Итак, уравнения Максвелла
остаются неизменными.
