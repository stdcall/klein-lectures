#import "main-defs.typ": *

#subpara[Возвращение к $x,y,z,t$] <ii:lorentz-real-coordinates>
#source(539)
Вернувшись снова от обозначений $x_1,x_2,x_3,x_4$ к $x,y,z,l$ и понимая под
$abs(alpha comma beta comma gamma comma epsilon)$ некоторую ортогональную
матрицу, я могу
#source(540)
записывать подстановки группы Лоренца в следующем виде: #equation[$
  cases(
    x'=alpha_1 x+beta_1 y+gamma_1 z+epsilon_1 l+zeta_1,
    y'=alpha_2 x+beta_2 y+gamma_2 z+epsilon_2 l+zeta_2,
    z'=alpha_3 x+beta_3 y+gamma_3 z+epsilon_3 l+zeta_3,
    l'=alpha_4 x+beta_4 y+gamma_4 z+epsilon_4 l+zeta_4
  )
$] <eq:ii-2-lorentz-affine>
Здесь мы должны теперь подставить $i c t$ и $i c t'$ вместо $l$ и $l'$. После
этого мы смотрим, как в подстановках данной группы проявляется требование
вещественности всех коэффициентов, сообразно физическим применениям, и
обнаруживаем, что в @eq:ii-2-lorentz-affine в разряд чисто мнимых надо перевести
$epsilon_1,epsilon_2,epsilon_3$ и $alpha_4,beta_4,gamma_4,zeta_4$.

Кроме того, согласно правилу @eq:ii-2-six-components раскрываем снова
$lambda_(i k)$ как $U,V,W,L,M,N$ и, наконец, $U,V,W$ заменяем на их значения
$i X,i Y,i Z$. Тогда обнаруживается, что мы должны принимать $X,Y,Z,L,M,N$
когредиентными двучленным минорам матрицы
$
  mat(delim: "|", dif x, dif y, dif z, dif t; delta x, delta y, delta z, delta t),
$
а именно, #equation[$
  cases(
    X ~ c(dif x delta t-delta x dif t), quad Y ~ c(dif y delta t-delta y dif t), quad Z ~ c(dif z delta t-delta z dif t),
    L ~ (dif y delta z-delta y dif z), quad M ~ (dif z delta x-delta z dif x), quad N ~ (dif x delta y-delta x dif y).
  )
$] <eq:ii-2-field-minors>
Этим сказано все о линейных преобразованиях первоначально заданных уравнений
Максвелла @eq:ii-2-maxwell-electric и @eq:ii-2-maxwell-magnetic в себя.

Мы непроизвольно возвращаемся мысленно к тому тезису, который в свое время
(1832) защищал #person("Якоби", 123)Якоби при вступлении в состав факультета в
Кенигсберге (ср. т. 1, @i:jacobi-thesis[биографию Якоби] в @i:crelle[третьей
  главе]) и который по ходу дела здесь раз за разом подтверждался: Mathesis est
scientia eorum, quae per se clara sunt (математика — наука о том, что ясно само
по себе). Так оно и есть, когда изучают результат задним числом. Но историческое
развитие, о котором мы сейчас и хотим доложить, любит кривые тропы. Бросим же
достаточно общий взгляд на физическое содержание теорий.
