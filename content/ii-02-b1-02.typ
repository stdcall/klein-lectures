#import "main-defs.typ": *

#subpara[Группа Лоренца в ортогональной форме] <ii:orthogonal-lorentz>
#source(537)
Искусственный прием, с которого мы здесь начинаем, состоит в том, что вместо
времени $t$ мы вводим новую переменную #equation[$
  i c t=l
$] <eq:ii-2-imaginary-time>
и далее, чтобы исключить мнимость из дифференциальных уравнений, полагаем
#equation[$ i X=U, quad i Y=V, quad i Z=W. $] <eq:ii-2-imaginary-fields>
Дифференциальное выражение $dif s^2$ и оператор $square$ принимают тогда простой
вид: #equation[$
  dif s^2=dif x^2+dif y^2+dif z^2+dif l^2 \
  square=frac(partial^2, partial x^2)+frac(partial^2, partial y^2)+frac(partial^2, partial z^2)+frac(partial^2, partial l^2);
$] <eq:ii-2-euclidean-interval>
_группа Лоренца в той мере, в какой она действует на дифференциалы_
$dif x,dif y,dif z,dif l$, _сводится к их ортогональному преобразованию._

Уравнения же Максвелла при наглядном упорядочении их членов записываются как:
#symbol-equation("I′")[$
  cases(
    0=frac(partial N, partial y)-frac(partial M, partial z)+frac(partial U, partial l),
    0=-frac(partial N, partial x)+frac(partial L, partial z)+frac(partial V, partial l),
    0=frac(partial M, partial x)-frac(partial L, partial y)+frac(partial W, partial l),
    0=-frac(partial U, partial x)-frac(partial V, partial y)-frac(partial W, partial z)
  )
$] <eq:ii-2-maxwell-i-prime>
#symbol-equation("II′")[$
  cases(
    0=frac(partial W, partial y)-frac(partial V, partial z)+frac(partial L, partial l),
    0=-frac(partial W, partial x)+frac(partial U, partial z)+frac(partial M, partial l),
    0=frac(partial V, partial x)-frac(partial U, partial y)+frac(partial N, partial l),
    0=-frac(partial L, partial x)-frac(partial M, partial y)-frac(partial N, partial z)
  )
$] <eq:ii-2-maxwell-ii-prime>
Тройки $L,M,N$ и $U,V,W$ здесь вполне равноправны друг другу. Одновременно
симметричную форму приобретает зависимость 4 уравнений @eq:ii-2-maxwell-electric
или @eq:ii-2-maxwell-magnetic друг от друга: #equation[$
  frac(partial lr(()), partial x)+frac(partial lr(()), partial y)+frac(partial lr(()), partial z)+frac(partial lr(()), partial l)=0.
$] <eq:ii-2-symmetric-dependence>
Структура @eq:ii-2-maxwell-i-prime и @eq:ii-2-maxwell-ii-prime при этом
напоминает кососимметрические матрицы.

#source(538)
Все это становится еще отчетливее, если различие переменных отмечать индексами.
Переобозначаем: #equation[$
  x,y,z,l ~ x_1,x_2,x_3,x_4,
$] <eq:ii-2-four-coordinates>
а
$ U,V,W,L,M,N $
попеременно как #equation[$
  lambda_(1 4),lambda_(2 4),lambda_(3 4),lambda_(2 3),lambda_(3 1),lambda_(1 2)
$] <eq:ii-2-six-components>
или же $mu_(2 3),mu_(3 1),mu_(1 2),mu_(1 4),mu_(2 4),mu_(3 4)$.

Для большей гибкости формул, считаем далее $lambda_(i k)=-lambda_(k i)$,
$mu_(i k)=-mu_(k i)$, $lambda_(i i)=mu_(i i)=0$.

Наши уравнения @eq:ii-2-maxwell-i-prime и @eq:ii-2-maxwell-ii-prime записываются
тогда в терминах #symbol-equation("I″")[
  $
    cases(
      0=frac(partial lambda_(1 2), partial x_2)+frac(partial lambda_(1 3), partial x_3)+frac(partial lambda_(1 4), partial x_4),
      0=frac(partial lambda_(2 1), partial x_1)+frac(partial lambda_(2 3), partial x_3)+frac(partial lambda_(2 4), partial x_4),
      0=frac(partial lambda_(3 1), partial x_1)+frac(partial lambda_(3 2), partial x_2)+frac(partial lambda_(3 4), partial x_4),
      0=frac(partial lambda_(4 1), partial x_1)+frac(partial lambda_(4 2), partial x_2)+frac(partial lambda_(4 3), partial x_3)
    )
  $] <eq:ii-2-maxwell-i-double>
#symbol-equation("II″")[
  $
    cases(
      0=frac(partial lambda_(3 4), partial x_2)+frac(partial lambda_(4 2), partial x_3)+frac(partial lambda_(2 3), partial x_4),
      0=frac(partial lambda_(4 3), partial x_1)+frac(partial lambda_(1 4), partial x_3)+frac(partial lambda_(3 1), partial x_4),
      0=frac(partial lambda_(2 4), partial x_1)+frac(partial lambda_(4 1), partial x_2)+frac(partial lambda_(1 2), partial x_4),
      0=frac(partial lambda_(3 2), partial x_1)+frac(partial lambda_(1 3), partial x_2)+frac(partial lambda_(2 1), partial x_3)
    )
  $] <eq:ii-2-maxwell-ii-double>
а в терминах $mu_(i k)$ как раз наоборот: #symbol-equation("I‴")[
  $
    cases(
      0=frac(partial mu_(3 4), partial x_2)+frac(partial mu_(4 2), partial x_3)+frac(partial mu_(2 3), partial x_4),
      0=frac(partial mu_(4 3), partial x_1)+frac(partial mu_(1 4), partial x_3)+frac(partial mu_(3 1), partial x_4),
      0=frac(partial mu_(2 4), partial x_1)+frac(partial mu_(4 1), partial x_2)+frac(partial mu_(1 2), partial x_4),
      0=frac(partial mu_(3 2), partial x_1)+frac(partial mu_(1 3), partial x_2)+frac(partial mu_(2 1), partial x_3)
    )
  $] <eq:ii-2-maxwell-i-triple>
#symbol-equation("II‴")[
  $
    cases(
      0=frac(partial mu_(1 2), partial x_2)+frac(partial mu_(1 3), partial x_3)+frac(partial mu_(1 4), partial x_4),
      0=frac(partial mu_(2 1), partial x_1)+frac(partial mu_(2 3), partial x_3)+frac(partial mu_(2 4), partial x_4),
      0=frac(partial mu_(3 1), partial x_1)+frac(partial mu_(3 2), partial x_2)+frac(partial mu_(3 4), partial x_4),
      0=frac(partial mu_(4 1), partial x_1)+frac(partial mu_(4 2), partial x_2)+frac(partial mu_(4 3), partial x_3)
    )
  $] <eq:ii-2-maxwell-ii-triple>
Тот и другой способы записи имеют свои преимущества. Однако для дальнейшего
оказывается лучше всего соединить блоки @eq:ii-2-maxwell-i-double и
@eq:ii-2-maxwell-ii-triple, которые
#source(539)
в конце концов можно записать следующим образом: #equation[$
  sum_k frac(partial lambda_(i k), partial x_k)=0, quad sum_k frac(partial mu_(i k), partial x_k)=0 quad "при" i=1,2,3,4.
$] <eq:ii-2-maxwell-tensor>
Переход к упоминавшейся теореме таков: Каждая четверка этих преобразованных
уравнений остается точно так же справедливой, если ортогональная подстановка
$dif x_i$ с определителем $+1$ сопровождается заменой $lambda_(i k)$ и
$mu_(i k)$ по образцу компонентов 6-тензора с элементами
$ dif x_i delta x_k-dif x_k delta x_i, $
где система дифференциалов $delta x$ мыслится когредиентной к $dif x$#ed-note[У
  Клейна обе шестёрки преобразуются одинаково при любой ортогональной
  подстановке. При перемене знака $x_1$ компонента $lambda_(1 4)$ меняет знак, а
  равная ей $mu_(2 3)$ по такому правилу сохранила бы знак. Если $lambda$
  преобразуется как в тексте, для $mu$ нужен дополнительный множитель $det A$,
  где $A$ — матрица подстановки. На равенстве нулю это не сказывается.].

Проверка непосредственно опирается на наши более ранние
инвариантно-теоретические выкладки. Пусть координаты $lambda_(i k)$ и $mu_(i k)$
принадлежат 6-тензорам, а $u_k$ какому-нибудь произвольному 4-тензору, тогда
суммы
$
  sum_k u_k lambda_(i k) quad "и" quad sum_k u_k mu_(i k) quad "при" i=1,2,3,4 #[#metadata("page") <ii:call-02-01>@ii:note-02-01[#super[\*]]]
$
оказываются тоже координатами 4-вектора. Когда на роль $u_k$ выбираются
операторные символы $frac(partial, partial x_k)$, как раз и получаются левые
части @eq:ii-2-maxwell-tensor. Последние, согласно самим уравнениям
@eq:ii-2-maxwell-tensor, для данных $lambda_(i k)$ и $mu_(i k)$ обращаются в
нуль тождественно (т.~е. по компонентам). Но мы только что сказали, что имеем
здесь дело с 4-вектором. В результате однородной подстановки его координаты,
бывшие нулями, останутся нулевыми и после нее.

Этим, в принципе, рассмотрение вопроса завершено; в нижеследующем параграфе речь
идет только о том, чтобы приспособить полученный результат к первоначальным
переменным $x,y,z,t$ и $X,Y,Z,L,M,N$#note[При более точном изложении,
  естественно, следовало бы выяснить, при каких добавочных условиях из
  неизменности уравнений Максвелла по отношению к ортогональным преобразованиям
  $dif x_i$ следует, что $lambda_(i k)$ и $mu_(i k)$ изменяются, как предписано
  в тексте. — Величины, обозначенные $lambda_(i k)$ и $mu_(i k)$, находятся,
  кстати, в такой же взаимной связи, как $p_(i k)$ и $q_(i k)$ при нашем
  введении грассмановых ступеней (@ii:grassmann); при сохранении ориентации это
  когредиентная связь, поскольку на указанные величины переносится факт стирания
  различия между когредиентностью и контрагредиентностью при ортогональных
  преобразованиях [ср. @ii:note-01-12[пояснение 12 к первой главе]. — _Прим.
  ред._]].
