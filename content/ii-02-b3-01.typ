#import "main-defs.typ": *

#division[Выявление условий вещественности в группе
  Лоренца] <ii:lorentz-reality>
#source(581)
Сейчас нам предстоит заняться теми определениями и изменениями, которые
необходимы, когда вместо $x,y,z,l$ мы снова подставляем $x,y,z,epsilon c t$
(понимая под $c$ скорость света) и ограничиваемся при этом _вещественными_
значениями $x,y,z,t$. Совокупность этих вещественных $x,y,z,t$ мы вслед за
#person("Минковский", 73)Минковским называем _миром_.

#subpara[Введение] <ii:real-lorentz-introduction>
+ Фундаментальная квадратичная форма, условие инвариантности которой определяет
  однородные преобразования Лоренца, теперь выглядит как: #next-equation(
    1,
  )#equation[$
    f=(x-x_0)^2+(y-y_0)^2+(z-z_0)^2-c^2(t-t_0)^2.
  $] <eq:ii-2-real-interval>
  Корень из нее $sqrt(f)$ мы считаем _расстоянием_ между двумя мировыми точками,
  так что для расстояния $dif s$ двух бесконечно близких точек получается:
  #equation[$
    dif s^2=dif x^2+dif y^2+dif z^2-c^2 dif t^2. #note[Естественно руководиться
      такой из дифференциальных форм, которая сокращает запись; стоит
      подчеркнуть, что при группе Лоренца мы еще имеем дело только лишь с
      алгебраическими принципами элементарной теории инвариантов, точнее, с
      построениями #person("Грассман", 36)Грассмана–#person("Кели", 47)Кели и не
      стремимся к #person("Риман", 90)Риману с его общим
      $dif s^2=sum_(i,k) a_(i k) dif x_i dif x_k$ (с $a_(i k)$, зависящими от
      $x$ «как угодно»).]
  $] <eq:ii-2-real-line-element>
  Наряду с такой _длиной_ $dif s$ линейного элемента — сообразно
  знакопеременному характеру квадратичной формы — целесообразно вводить его
  _длительность_ $dif tau$. Именно полагаем #equation[$
    dif tau^2=dif t^2-frac(dif x^2+dif y^2+dif z^2, c^2).
  $] <eq:ii-2-proper-time>

+ Когредиентность и контрагредиентность сейчас больше не совпадают в точности.
  Основываемся на том, что скаляром, во всяком случае, является поляра
  дифференциальной формы @eq:ii-2-real-line-element: #equation[$
    dif x dif' x+dif y dif' y+dif z dif' z-c^2 dif t dif' t.
  $] <eq:ii-2-real-polar>
  С другой стороны, пожелаем, чтобы скаляром была линейная форма #equation[$
    u dif' x+v dif' y+w dif' z+overline(w) dif' t.
  $] <eq:ii-2-covector-pairing>
  #source(582)
  Введенные $u,v,w,overline(w)$, контрагредиентные к
  $dif' x,dif' y,dif' z,dif' t$ или также $dif x,dif y,dif z,dif t$, могут,
  очевидно, преобразоваться только как $dif x,dif y,dif z,-c^2 dif t$. Новое
  представление через них квадратичной формы: #equation[$
    u^2+v^2+w^2-frac(overline(w)^2, c^2).
  $] <eq:ii-2-covector-norm>
  В связи с этим различаем все время 4-векторы двоякого вида (дуальные друг
  другу).

+ В частности, операторы
  $
    frac(partial, partial x),frac(partial, partial y),frac(partial, partial z),frac(partial, partial t)
  $
  будут теперь контрагредиентны к $dif x,dif y,dif z,dif t$. Соответственно, по
  заданной скалярной функции $f$ из производных первого порядка строится сейчас
  скаляр #equation[$
    lr((frac(partial f, partial x)))^2+lr((frac(partial f, partial y)))^2+lr((frac(partial f, partial z)))^2-frac(1, c^2)lr((frac(partial f, partial t)))^2,
  $] <eq:ii-2-real-gradient-norm>
  а обозначение $square$ соотносится с дифференциальным оператором второго
  порядка: #equation[$
    square=frac(partial^2, partial x^2)+frac(partial^2, partial y^2)+frac(partial^2, partial z^2)-frac(1, c^2)frac(partial^2, partial t^2).
  $] <eq:ii-2-real-dalembertian>
  Большой дивергенцией поля векторов второго вида служит #equation[$
    frac(partial u, partial x)+frac(partial v, partial y)+frac(partial w, partial z)-frac(1, c^2)frac(partial overline(w), partial t)=op("div")(u).
  $] <eq:ii-2-real-divergence>

+ Прежние ортогональные подстановки:
  $
    dif' x_1=alpha_(1 1) dif x_1+alpha_(1 2) dif x_2+alpha_(1 3) dif x_3+alpha_(1 4) dif x_4
  $
  записываются теперь следующим образом: #equation[$
    dif' x=alpha_(1 1) dif x+alpha_(1 2) dif y+alpha_(1 3) dif z+epsilon c alpha_(1 4) dif t, \
    dif' y=alpha_(2 1) dif x+alpha_(2 2) dif y+alpha_(2 3) dif z+epsilon c alpha_(2 4) dif t, \
    dif' z=alpha_(3 1) dif x+alpha_(3 2) dif y+alpha_(3 3) dif z+epsilon c alpha_(3 4) dif t, \
    dif' t=frac(alpha_(4 1) dif x+alpha_(4 2) dif y+alpha_(4 3) dif z, epsilon c)+alpha_(4 4) dif t.
  $] <eq:ii-2-real-linear-transform>
  #source(583)
  Поскольку мы впредь ограничиваем группу Лоренца _вещественными_ подстановками
  $x,y,z,t$, то нужно использовать чисто мнимые
  $alpha_(1 4),alpha_(2 4),alpha_(3 4)$ и $alpha_(4 1),alpha_(4 2),alpha_(4 3)$,
  считая остальные $alpha_(i k)$ вещественными, это ясно видно уже на простых
  примерах систем $dif x,dots,dif t$.

  Иное, основанное на бикватернионах, представление так определенных однородных
  подстановок Лоренца получается переформулировкой выкладок
  @ii:lorentz-quaternions следующим образом: Пусть
  $ epsilon'=frac(sqrt(-1), c). $
  Далее возьмем вещественные кватернионы#note[Т.~е. $A_1,dots,D_2$ вещественны.]
  $
    Q_1=i A_1+j B_1+k C_1+D_1, \
    Q_2=i A_2+j B_2+k C_2+D_2,
  $
  которые удовлетворяют «условию ортогональности»:
  $ A_1 A_2+B_1 B_2+C_1 C_2+D_1 D_2=0. $
  Тогда подстановка @eq:ii-2-real-linear-transform записывается в форме:
  #equation[$
    (dif' t+epsilon'(i dif' x+j dif' y+k dif' z))(Q_1-epsilon' Q_2)= \
    (Q_1+epsilon' Q_2)(dif t+epsilon'(i dif x+j dif y+k dif z)).
  $] <eq:ii-2-real-biquaternion>

+ Скажем еще о четырехмерном потенциале $q_x,q_y,q_z,q_t$ и связанном с ним
  способе записи уравнений Максвелла. Наши новые $q$ рассматриваются как вектор
  второго вида, поскольку, как было замечено в @ii:four-potential, комбинация
  $q_x dif x+q_y dif y+q_z dif z+q_t dif t$ должна быть скаляром. Вытекающее из
  этого соотношение с прежними $q_1,q_2,q_3,q_4$ таково: #equation[$
    q_x=q_1,quad q_y=q_2,quad q_z=q_3,quad q_t=epsilon c q_4.
  $] <eq:ii-2-real-potential-components>
  Ограничение на дивергенцию гласит: #equation[$
    frac(partial q_x, partial x)+frac(partial q_y, partial y)+frac(partial q_z, partial z)-frac(1, c^2)frac(partial q_t, partial t)=0.
  $] <eq:ii-2-real-potential-gauge>
  Напряженности электромагнитного поля теперь задаются минорами матрицы
  $
    mat(delim: "|", frac(partial, partial x), frac(partial, partial y), frac(partial, partial z), frac(1, epsilon c)frac(partial, partial t); q_x, q_y, q_z, frac(q_t, epsilon c)).
  $
  #source(584)
  Приняв во внимание, что надо положить
  $
    lambda_(1 4)=epsilon X,quad lambda_(2 4)=epsilon Y,quad lambda_(3 4)=epsilon Z,quad lambda_(2 3)=L,quad lambda_(3 1)=M,quad lambda_(1 2)=N,
  $
  получаем: #equation[$
    X=frac(1, c)lr((frac(partial q_x, partial t)-frac(partial q_t, partial x))),dots, \
    L=frac(partial q_z, partial y)-frac(partial q_y, partial z),dots,
  $] <eq:ii-2-real-potential-fields>
  что соответствует приведенным в @eq:ii-2-lorentz-potentials формулам Лоренца,
  если мы введем его трехмерный векторный потенциал $a=-(q_x,q_y,q_z)$ и его
  «скалярный» потенциал $phi=frac(q_t, c)$ (смотри формулу
  @eq:ii-2-potential-identification). Но и для новых $q$, кроме
  @eq:ii-2-real-potential-gauge, имеют силу еще уравнения: #equation[$
    square q_x=0,quad square q_y=0,quad square q_z=0,quad square q_t=0,
  $] <eq:ii-2-real-potential-wave>
  где под $square$ понимается оператор @eq:ii-2-real-dalembertian.
