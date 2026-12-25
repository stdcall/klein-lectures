#import "main-defs.typ": *

#division[Рассмотрение группы Лоренца в ортогональной
  форме] <ii:lorentz-orthogonal-analysis>
#source(555)
Наше дальнейшее обсуждение теории относительности группы Лоренца само собой
расчленяется на две части. Сначала выставляем на первый план внутреннюю
симметричность построений, для чего употребляем _ортогональный_ способ записи
подстановок $x_1,x_2,x_3,x_4$ и т.~д. как исходных переменных соответственно
@ii:orthogonal-lorentz. Затем учтем особые _условия вещественности_ группы
Лоренца. Это разделение, при всем желании избежать повторений, нецелесообразно
доводить до конца, но в общем оно будет все же характерно для последующих
разделов II и III.

#subpara[Необходимые элементы четырехмерного
  анализа] <ii:four-dimensional-analysis>
+ Координаты $x_1,x_2,x_3,x_4$ (или также $y_1,y_2,y_3,y_4$ и т.~д.) точек
  четырехмерного «мира», в котором группа Лоренца представлена совокупностью
  $infinity^(1 0)$ таких неоднородных линейных подстановок #next-equation(
    1,
  )#equation[$
    x'_i=alpha_i x_1+beta_i x_2+gamma_i x_3+epsilon_i x_4+zeta_i quad (i=1,dots,4),
  $] <eq:ii-2-orthogonal-affine>
  в которых $alpha_i,beta_i,gamma_i,epsilon_i$ образуют ортогональную матрицу с
  определителем 1.

+ 4-векторы, т.~е. комплексы 4 величин, претерпевающих однородные подстановки,
  для которых сохраняется представление @eq:ii-2-orthogonal-affine с вычеркнутым
  $zeta_i$. Простые примеры дают разности двух наборов точечных координат
  $ x_1-y_1,quad x_2-y_2,quad x_3-y_3,quad x_4-y_4 $
  и в особенности дифференциалы
  $ dif x_1,quad dif x_2,quad dif x_3,quad dif x_4; $
  точно так же, как операторы частного дифференцирования
  $
    frac(partial, partial x_1),quad frac(partial, partial x_2),quad frac(partial, partial x_3),quad frac(partial, partial x_4),
  $
  #source(556)
  поскольку при ортогональных подстановках различие когредиентности и
  контрагредиентности исчезает.

  В дальнейшем мы будем иметь дело не только с отдельными векторами, но и с
  векторными полями. Вообще 4-векторы, не обязательно сводящиеся к набору
  координат точки, обозначаем как #equation[$
    u_1,u_2,u_3,u_4 quad "или" quad v_1,v_2,v_3,v_4 quad "и т.~д."
  $] <eq:ii-2-four-vectors>
  Простейшие скаляры, появляющиеся в векторном анализе, представляют собой
  квадратичные формы #equation[$
    u_1^2+u_2^2+u_3^2+u_4^2 quad "или" quad v_1^2+v_2^2+v_3^2+v_4^2
  $] <eq:ii-2-four-norms>
  и соответствующие поляры #equation[$
    u_1 v_1+u_2 v_2+u_3 v_3+u_4 v_4.
  $] <eq:ii-2-four-polar>
  Как просто о специальном случае @eq:ii-2-four-polar, для векторного поля
  $u(x)$ можно теперь говорить о _большой дивергенции_ #equation[$
    frac(partial u_1, partial x_1)+frac(partial u_2, partial x_2)+frac(partial u_3, partial x_3)+frac(partial u_4, partial x_4)=op("div")(u);
  $] <eq:ii-2-four-divergence>
  прилагательное «большой», которое мы употребляем вслед за #person(
    "Зоммерфельд",
    43,
  )Зоммерфельдом, должно здесь и в других, сходных случаях напоминать, что мы
  имеем дело не с тремя, а с четырьмя переменными.

+ Пусть $f(x)$ означает какой-нибудь скаляр, тогда
  $
    frac(partial f, partial x_1),quad frac(partial f, partial x_2),quad frac(partial f, partial x_3),quad frac(partial f, partial x_4)
  $
  образуют 4-вектор, _большой градиент_ $f$. Из него вновь строятся скаляры, с
  одной стороны,
  $
    lr((frac(partial f, partial x_1)))^2+lr((frac(partial f, partial x_2)))^2+lr((frac(partial f, partial x_3)))^2+lr((frac(partial f, partial x_4)))^2,
  $
  с другой стороны,
  $
    frac(partial^2 f, partial x_1^2)+frac(partial^2 f, partial x_2^2)+frac(partial^2 f, partial x_3^2)+frac(partial^2 f, partial x_4^2),
  $
  причем последний мы, как и раньше, обозначаем #equation[$
    square f.
  $] <eq:ii-2-four-laplacian>

+ #source(557)
  6-тензоры, т.~е. комплексы по 6 величин $lambda_(i k)$ (или также $mu_(i k)$),
  которые подвергаются подстановкам, как миноры $p_(i k)$ (или $q_(i k)$)
  двухстрочной матрицы, составленной из 4-векторов
  $ mat(delim: "|", u_1, u_2, u_3, u_4; v_1, v_2, v_3, v_4). $
  Для набора $lambda_(i k)$ существует _два инварианта_ #equation[$
    cases(Lambda=lambda_(1 4) lambda_(2 3)+lambda_(2 4) lambda_(3 1)+lambda_(3 4) lambda_(1 2), Omega=sum_(i<k) lambda_(i k)^2)
  $] <eq:ii-2-six-invariants>
  «Дуальные» $mu_(i k)$ обозримее всего получаются из равенств #equation[$
    mu_(i k)=frac(partial Lambda, partial lambda_(i k)),
  $] <eq:ii-2-dual-components>
  с которыми $Lambda$ можно придать вид: #equation[$
    M=mu_(1 4) mu_(2 3)+mu_(2 4) mu_(3 1)+mu_(3 4) mu_(1 2).
  $] <eq:ii-2-dual-pfaffian>
  Также получается и наоборот: #equation[$
    lambda_(i k)=frac(partial M, partial mu_(i k)).
  $] <eq:ii-2-dual-inverse>
  Между прочим, мы снова будем при необходимости принимать в расчетах:
  #equation[$
    lambda_(i k)=-lambda_(k i),quad lambda_(i i)=0
  $] <eq:ii-2-skew-convention>
  (и точно так же для $mu_(i k)$). Естественно, мы особо выделяем индекс 4.

+ Далее важен специальный 6-тензор, выводящийся — на основе произвольного
  4-вектора $u$ — из матрицы
  $
    mat(delim: "|", frac(partial, partial x_1), frac(partial, partial x_2), frac(partial, partial x_3), frac(partial, partial x_4); u_1, u_2, u_3, u_4),
  $
  именно: #equation[$
    lambda_(i k)=frac(partial u_k, partial x_i)-frac(partial u_i, partial x_k).
  $] <eq:ii-2-four-curl>
  Мы называем его $op("Rot") u$, _большим ротором_ векторного поля $(u)$.

  #source(558)
  Из координат $lambda_(i k)$ или $mu_(i k)$ произвольного 6-тензора и координат
  произвольного 4-вектора $u_i$ можно составить, как уже было упомянуто в
  @ii:orthogonal-lorentz, два новых 4-вектора по следующей простой схеме:
  #equation[$
    v_i=sum_k lambda_(i k) u_k quad "или" quad v'_i=sum_k mu_(i k) u_k.
  $] <eq:ii-2-tensor-contractions>

+ Давая здесь все же кое-что новое, заметим, что из координат $lambda_(i k)$
  двояким способом можно образовать тройки величин, называемые нами
  _3-тензорами_.

  Именно, берем два скаляра
  $ Omega plus.minus 2 Lambda, $
  это тернарные инварианты
  $
    (lambda_(1 4) plus.minus lambda_(2 3))^2+(lambda_(2 4) plus.minus lambda_(3 1))^2+(lambda_(3 4) plus.minus lambda_(1 2))^2,
  $
  и можно по их виду понять, что две тройки величин #equation[$
    lambda_(1 4)+lambda_(2 3),quad lambda_(2 4)+lambda_(3 1),quad lambda_(3 4)+lambda_(1 2) \
    "и" quad lambda_(1 4)-lambda_(2 3),quad lambda_(2 4)-lambda_(3 1),quad lambda_(3 4)-lambda_(1 2)
  $] <eq:ii-2-three-tensors>
  испытывают свои ортогональные (не когредиентно друг другу) подстановки: к
  подробностям мы еще вернемся в @ii:lorentz-quaternions. Здесь следует
  напомнить исходное электромагнитное истолкование $lambda_(i k)$. Имеем
  $
    lambda_(2 3)=L,quad lambda_(3 1)=M,quad lambda_(1 2)=N, \
    lambda_(1 4)=i X,quad lambda_(2 4)=i Y,quad lambda_(3 4)=i Z.
  $
  Образовав тройки @eq:ii-2-three-tensors, мы пришли, следовательно, к
  комплексным комбинациям #equation[$
    L plus.minus i X,quad M plus.minus i Y,quad N plus.minus i Z,
  $] <eq:ii-2-complex-fields>
  которые разные авторы уже часто использовали при анализе уравнений Максвелла,
  хотя принцип их составления выступает только здесь.

+ Наконец, _10-тензоры_, уже упоминавшиеся выше (@ii:vector-tensor-algebra).
  Отправляемся от совокупности коэффициентов $a_(i k)$ квадратичной формы,
  составляемой из координат какого-либо 4-вектора, эти коэффициенты при действии
  группы Лоренца должны испытывать такие подстановки, чтобы значение #equation[$
    sum_(i,k) a_(i k) u_i u_k
  $] <eq:ii-2-ten-tensor-form>
  #source(559)
  оставалось постоянным. В указанном месте упоминался и специальный 10-тензор с
  коэффициентами
  $ delta_(i k)=0 quad (i!=k),quad delta_(i i)=1. $

+ Простой способ вывести 10-тензор из 6-тензора. Если по типу
  @eq:ii-2-tensor-contractions написать
  $ v_i=sum_k lambda_(i k) u_k, $
  то получаем новый 4-вектор, а если повторить ту же подстановку, то
  $ w_h=sum_i lambda_(h i) v_i. $
  Собрав это вместе, получаем
  $ w_h=sum_i sum_k lambda_(h i) lambda_(i k) u_k, $
  и в результате выделения коэффициентов, симметричных, как оказывается, по
  отношению к главной диагонали, имеем 10-тензор#metadata(
    "page",
  ) <ii:call-02-03>@ii:note-02-03[#super[\*]].

  Полезно подробно выписать матрицу этих коэффициентов. При подходящей нумерации
  индексов она имеет вид:
  $
    mat(
      -lambda_(1 2)^2-lambda_(1 3)^2-lambda_(1 4)^2, lambda_(1 3) lambda_(3 2)+lambda_(1 4) lambda_(4 2), lambda_(1 4) lambda_(4 3)+lambda_(1 2) lambda_(2 3), lambda_(1 2) lambda_(2 4)+lambda_(1 3) lambda_(3 4);
      lambda_(2 3) lambda_(3 1)+lambda_(2 4) lambda_(4 1), -lambda_(2 3)^2-lambda_(2 4)^2-lambda_(2 1)^2, lambda_(2 4) lambda_(4 3)+lambda_(2 1) lambda_(1 3), lambda_(2 1) lambda_(1 4)+lambda_(2 3) lambda_(3 4);
      lambda_(3 2) lambda_(2 1)+lambda_(3 4) lambda_(4 1), lambda_(3 4) lambda_(4 2)+lambda_(3 1) lambda_(1 2), -lambda_(3 4)^2-lambda_(3 1)^2-lambda_(3 2)^2, lambda_(3 1) lambda_(1 4)+lambda_(3 2) lambda_(2 4);
      lambda_(4 2) lambda_(2 1)+lambda_(4 3) lambda_(3 1), lambda_(4 3) lambda_(3 2)+lambda_(4 1) lambda_(1 2), lambda_(4 1) lambda_(1 3)+lambda_(4 2) lambda_(2 3), -lambda_(4 1)^2-lambda_(4 2)^2-lambda_(4 3)^2
    ).
  $
  Добавив здесь всюду $frac(1, 2) delta_(i k) dot Omega$, получаем другую
  матрицу#metadata("page") <ii:call-02-04>@ii:note-02-04[#super[\*]], которая
  играет важную роль при исследованиях электромагнитного поля в терминах
  $lambda_(i k)$ и заслуживает поэтому специального обозначения $F$: #equation[$
    F=mat(F_(1 2 3 4), -, -, -; -, F_(2 3 4 1), -, -; -, -, F_(3 4 1 2), -; -, -, -, F_(4 1 2 3)), \
    "где" quad F_(i j k l)=-frac(1, 2)(lambda_(i j)^2+lambda_(i k)^2+lambda_(i l)^2-lambda_(k l)^2-lambda_(l j)^2-lambda_(j k)^2).
  $] <eq:ii-2-world-tensor>
  #source(560)
  Элемент в правом нижнем углу, если его еще поделить на $c^2$ и переписать с
  помощью величин $X,Y,Z,L,M,N$, приобретает форму:
  $ frac(1, 2 c^2)(X^2+Y^2+Z^2+L^2+M^2+N^2). $
  Это выражение представляет собой удельную (на единицу объема) энергию
  электромагнитного поля, деленную на $c^2$. Отсюда особый интерес, проявляемый
  к 10-тензору $F$, так что иной раз его называют прямо-таки «мировым тензором».
  Удельная энергия, следовательно, не инвариантна сама по себе, она только
  представляет собой один из компонентов 10-тензора. К физическому истолкованию
  остальных компонентов мы вернемся позже.

+ Вообще из компонентов $a_(i k)$ 10-тензора и координат $u_k$ 4-вектора
  строится новый 4-вектор в форме
  $ sum_k a_(i k) u_k;quad i=1,2,3,4. $
  Опять находим специальный случай #equation[$
    sum_k frac(partial a_(i k), partial x_k) quad (i=1,dots,4).
  $] <eq:ii-2-tensor-divergence>
  Этот вектор #person("Зоммерфельд", 43)Зоммерфельд называет векторной
  дивергенцией 10-тензора $a_(i k)$. Для электромагнитного тензора $F$ она
  тождественно исчезает в силу уравнений Максвелла (как можно усмотреть в
  процессе составления $F$ или провести нужные выкладки по готовому результату).
  Этого мы коснемся также в @ii:orthogonal-maxwell.
