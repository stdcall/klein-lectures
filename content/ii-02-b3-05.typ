#import "main-defs.typ": *

#subpara[Элементарная оптика, в особенности геометрическая оптика как первое
  приближение для уравнений Максвелла] <ii:geometrical-optics>
#source(604)
В этом параграфе я хочу раскрыть, как общая оптика, т.~е. система приемов общего
интегрирования уравнений Максвелла, при подходящих условиях в трехмерной
подстановке переходит в обычные правила элементарной, волновой или
геометрической, оптики.

Общая оптика, как только что сказано, имеет дело с дифференциальными уравнениями
#next-equation(1)#equation[$
  square q_i=0,quad op("div") q=0.
$] <eq:ii-2-optical-maxwell>
Переход же к обычной волновой оптике осуществляем, подставив #equation[$
  q_i=c_i e^(frac(2 pi epsilon c, lambda)(t-phi(x, y, z))) quad (epsilon=sqrt(-1)),
$] <eq:ii-2-optical-ansatz>
где «длина волны» $lambda$ рассматривается как достаточно малая величина, чтобы
мы имели право во всех встречающихся уравнениях отбрасывать низшие степени
$1/lambda$ в сравнении с высшими.

Тогда соответственно из каждого уравнения $square q_i=0$ получается #equation[$
  lr((frac(partial phi, partial x)))^2+lr((frac(partial phi, partial y)))^2+lr((frac(partial phi, partial z)))^2=frac(1, c^2).
$] <eq:ii-2-optical-eikonal>
_Это дифференциальное уравнение в частных производных первого порядка_
@eq:ii-2-spatial-eikonal. Если $phi$ — решение @eq:ii-2-optical-eikonal, то
поверхности #equation[$ t=phi(x, y, z)+"const" $] <eq:ii-2-optical-wavefronts>
в трехмерном пространстве для различных значений $t$ представляют отдельные
световые волны общего волнового пакета. Это — в элементарном смысле —
эквидистантные поверхности с общей системой нормалей, причем расстояние между
двумя поверхностями, соответствующими значениям $t_1$ и $t_2$, будучи измерено
вдоль любой такой нормали, составляет $c abs(t_1-t_2)$. Сами нормали мы называем
световыми лучами, принадлежащими данному волновому пакету. Они являются
проекциями геодезических линий («характеристик»), из которых сплетаются
многообразия @eq:ii-2-optical-wavefronts в пространстве $x,y,z,t$.

Последнее понятие относится к арсеналу _геометрической_ оптики. Чтобы прийти к
полностью _волновой_ оптике, используем условие дивергенции
@eq:ii-2-optical-maxwell #equation[$
  c_1 frac(partial phi, partial x)+c_2 frac(partial phi, partial y)+c_3 frac(partial phi, partial z)+frac(c_4, c^2)=0
$] <eq:ii-2-optical-transversality>
#source(605)
и с его помощью рассчитываем по формуле @eq:ii-2-real-potential-fields
электрический вектор $(X,Y,Z)$ и магнитный вектор $(L,M,N)$. Находим таким
образом: #equation[$
  X=frac(2 epsilon pi, lambda)e^(frac(2 epsilon pi c, lambda)(t-phi)) dot lr((c_1+c_4 frac(partial phi, partial x))) quad "и т. д.,"
$] <eq:ii-2-optical-electric-field>
#equation[$
  L=frac(2 epsilon pi c, lambda)e^(frac(2 epsilon pi c, lambda)(t-phi)) dot lr((c_2 frac(partial phi, partial z)-c_3 frac(partial phi, partial y))) quad "и т. д."
$] <eq:ii-2-optical-magnetic-field>
Отсюда выводим тождество #equation[$
  L frac(partial phi, partial x)+M frac(partial phi, partial y)+N frac(partial phi, partial z)=0
$] <eq:ii-2-optical-magnetic-transverse>
и, принимая во внимание @eq:ii-2-optical-transversality, также: #equation[$
  X frac(partial phi, partial x)+Y frac(partial phi, partial y)+Z frac(partial phi, partial z)=0.
$] <eq:ii-2-optical-electric-transverse>
Это значит, что как электрическое, так и магнитное колебания происходят в
плоскости, касательной к волновой поверхности. Далее: #equation[$
  X L+Y M+Z N=0;
$] <eq:ii-2-optical-orthogonal-fields>
и колебания обоих видов взаимно перпендикулярны.

Наконец, рассчитываем еще: #equation[$
  X^2+Y^2+Z^2=L^2+M^2+N^2= \
  -frac(4 pi^2, lambda^2)lr((c_1^2+c_2^2+c_3^2-frac(c_4^2, c^2)))e^(frac(4 pi epsilon c, lambda)(t-phi)),
$] <eq:ii-2-optical-field-norms>
в результате чего по формуле @eq:ii-2-physical-world-tensor получается значение
удельной энергии поля, деленной на $c^2$: #equation[$
  -frac(4 pi^2, lambda^2 c^2)lr((c_1^2+c_2^2+c_3^2-frac(c_4^2, c^2)))e^(frac(4 pi epsilon c, lambda)(t-phi)).
$] <eq:ii-2-optical-energy>
Вектор же, пропорциональный вектору Пойнтинга
(@eq:ii-2-physical-world-tensor)#ed-note[У Клейна величина
  @eq:ii-2-optical-poynting названа длиной вектора Пойнтинга. В действительности
  здесь стоит коэффициент при единичном векторе $c op("grad") phi$ в разложении
  тройки $P$ из последней строки @eq:ii-2-physical-world-tensor. Он может быть
  комплексным. Если $u$ — плотность энергии вещественного поля, то
  $op("div") P = (partial_t u)/c^2$ по @eq:ii-2-poynting-conservation. Поэтому в
  законе сохранения $partial_t u + op("div") S = 0$ физический поток
  $S = -c^2 P$ направлен в сторону движения волны.], который в силу
@eq:ii-2-optical-electric-transverse, @eq:ii-2-optical-orthogonal-fields
направлен вдоль световых лучей, имеет проекцию на направление движения
волн#note[Формулы @eq:ii-2-optical-energy и @eq:ii-2-optical-poynting дают не
  совсем то, что надо: не регулярную удельную энергию и ее поток, а их
  короткопериодические флуктуации. При правильном расчете надо сразу вместо
  выражения @eq:ii-2-optical-ansatz брать его сумму с комплексно сопряженным,
  см., например, М.~Борн, Э.~Вольф. _Основы оптики_. М., «Наука», 1970. перев.]:
#equation[$
  frac(4 pi^2, lambda^2 c)lr((c_1^2+c_2^2+c_3^2-frac(c_4^2, c^2)))e^(frac(4 pi epsilon c, lambda)(t-phi)).
$] <eq:ii-2-optical-poynting>
Этих несложных построений достаточно: я охотно признаю, что на точный предельный
переход, ведущий от @eq:ii-2-optical-maxwell к @eq:ii-2-optical-eikonal, мое
внимание обратил только уже #person("Дебай", 40)Дебай (Debye).
