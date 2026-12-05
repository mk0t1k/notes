#import "../requirements.typ": *
#import "../common.typ": *

= Несобственные кратные интегралы

В теории кратных интегралов Римана предполагалось, что:
1. Область интегрирования $E$ ограничена (и квадрируема / кубируема);
2. Подынтегральная функция $f(x)$ ограничена на $E$.

Если хотя бы одно из этих условий нарушается, возникает задача вычисления *несобственного кратного интеграла*.

Несобственные кратные интегралы бывают двух видов:
1. *Интегралы с бесконечными пределами* (интегрирование по неограниченной области $E$)
2. *Интегралы от неограниченных функций* (наличие особых точек разрыва в области интегрирования).

#Block[
  *Способ определения несобственных интегралов:* значение несобственного интеграла существенно зависит от используемой системы координат и выбора геометрии расширяющихся областей (исчерпаний).
]

== Интегрирование по неограниченной области

*Исчерпание множества*

#Blue(underline("Определение:")) *Исчерпанием множества* $E$ называется последовательность измеримых множеств ${E_n}$, таких что:
- $forall k >= 1: E_k subset E_(k + 1) subset E$
- $union.big_(n=1)^infinity E_n = E$

Рассмотрим функцию $n$ переменных $f(x_1, dots, x_n)$, заданную на неограниченном пространстве
#theorem[][
  Если для любого исчерпания ${E_n}$ множества $E$ существует предел интеграла
$ lim_(n -> infinity) integral_(E_n) f(x_1, dots, x_n) d x_1 dots d x_n = I $
  и этот предел не зависит от выбора исчерпания, то этот предел называется *несобственным интегралом* функции $f$ по области $E$.\
  _При этом если $I in RR$, то интеграл называется сходящимся, а если $I = infinity$, то интеграл называется расходящимся._
]

*Пример (интеграл Эйлера-Пуассона):*
$ I = iint_(RR^2) e^(-(x^2 + y^2)) d x d y = integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(x^2 + y^2)) d x d y $

Вычислим данный интеграл двумя различными способами исчерпания плоскости:

#grid(
  columns: (auto, 1fr),
  column-gutter: 12pt,
  row-gutter: 12pt,
  align: (center + horizon, left + horizon),
  [
    #canvas(length: 0.9cm, {
      import draw: *
      line((-2.1, 0), (2.1, 0), stroke: 0.7pt, mark: (end: "stealth", fill: black))
      line((0, -2.1), (0, 2.1), stroke: 0.7pt, mark: (end: "stealth", fill: black))
      circle((0, 0), radius: 0.75, stroke: 0.9pt + blue)
      circle((0, 0), radius: 1.45, stroke: 0.9pt + blue)
      content((0.8, 0.35), text(size: 8.5pt)[$E_1$], anchor: "west", fill: blue)
      content((1.5, 0.85), text(size: 8.5pt)[$E_n$], anchor: "west", fill: blue)
      content((2.2, 0), text(size: 8.5pt)[$x$], anchor: "west")
      content((0, 2.2), text(size: 8.5pt)[$y$], anchor: "south")
    })
  ],
  [
    #set text(size: 9.5pt)
    *1) Исчерпание вложенными кругами:* $E_n = {(x, y) in RR^2 mid(|) x^2 + y^2 < n^2}$. \
    Переходя к полярным координатам ($x = r cos phi, y = r sin phi$):
    $ iint_(E_n) e^(-(x^2 + y^2)) d x d y = integral_0^(2pi) d phi integral_0^n e^(-r^2) r d r = 2pi dot lr([- 1/2 e^(-r^2)])_0^n = pi (1 - e^(-n^2)) $
    При $n -> infinity$ получаем $lim_(n -> infinity) pi (1 - e^(-n^2)) = pi$, то есть интеграл сходится и равен $pi$.
  ],
  [
    #canvas(length: 0.9cm, {
      import draw: *
      line((-2.1, 0), (2.1, 0), stroke: 0.7pt, mark: (end: "stealth", fill: black))
      line((0, -2.1), (0, 2.1), stroke: 0.7pt, mark: (end: "stealth", fill: black))
      rect((-0.75, -0.75), (0.75, 0.75), stroke: 0.9pt + orange)
      rect((-1.45, -1.45), (1.45, 1.45), stroke: 0.9pt + orange)
      content((0.8, 0.35), text(size: 8.5pt)[$E_1$], anchor: "west", fill: orange)
      content((1.5, 0.85), text(size: 8.5pt)[$E_n$], anchor: "west", fill: orange)
      content((2.2, 0), text(size: 8.5pt)[$x$], anchor: "west")
      content((0, 2.2), text(size: 8.5pt)[$y$], anchor: "south")
    })
  ],
  [
    #set text(size: 9.5pt)
    *2) Исчерпание вложенными квадратами:* $E_n = {(x, y) in RR^2 mid(|) |x| < n, quad |y| < n}$. \
    По теореме Фубини интеграл распадается на произведение однократных интегралов:
    $ iint_(E_n) e^(-(x^2 + y^2)) d x d y = integral_(-n)^n e^(-x^2) d x integral_(-n)^n e^(-y^2) d y = (integral_(-n)^n e^(-t^2) d t)^2 $
    В силу независимости от способа исчерпания:
    $ lim_(n -> infinity) (integral_(-n)^n e^(-t^2) d t)^2 = pi quad => quad integral_(-infinity)^infinity e^(-t^2) d t = sqrt(pi) $
  ]
)

#align(center)[
  #Box[
    Если ${E_n}$ исчерпание $E$, то для любой функции $f$ интегрируемой по Римману:
    + $f |_(E_n) in cal(R)(E_n)$
    + $lim_(n -> infinity) integral_(E_n) f(x) d x = integral_E f(x) d x$
  ]
]

== Интегрирование неограниченных функций

Пусть функция $f(x) = f(x_1, dots, x_n)$ задана в замкнутой области $G subset RR^n$, внутри которой содержится особая точка $x^0 = (x_1^0, dots, x_n^0)$, в окрестности которой функция неограничена ($lim_(x -> x^0) |f(x)| = infinity$).

Обозначим через $U_epsilon (x^0)$ окрестность точки $x^0$ радиуса $epsilon$. Область $G_epsilon = G without U_epsilon (x^0)$ является областью непрерывности функции $f(x)$.

Тогда несобственный интеграл определяется как предел:
$ integral_G f(x) d x = lim_(epsilon -> 0) integral_(G_epsilon) f(x) d x $

#Block[
  *Главное отличие от функций одной переменной*
  В одномерном случае к точке разрыва можно приближаться лишь с двух сторон (слева и справа). В случае функций нескольких переменных ($n >= 2$) к особой точке ведет *бесконечно много направлений и путей*, поэтому для сходимости требуется независимость предела от формы стягивающейся окрестности.
]

*Пример (исследование сходимости степенной функции):*

Исследуем на сходимость интеграл:
$ integral_G |x|^(-alpha) d x, quad alpha > 0 $
где $G$ — единичный шар в трехмерном пространстве $RR^3$ ($|x| <= 1$), $x = (x_1, x_2, x_3)$, $|x| = sqrt(x_1^2 + x_2^2 + x_3^2)$. Единственная особая точка $(0, 0, 0)$, её окрестность -- шар радиуса $epsilon$: $G_epsilon = {x in RR^3 mid(|) epsilon <= |x| <= 1}$.

$ integral_G |x|^(-alpha) d x = lim_(epsilon -> 0) iiint_(G_epsilon) r^(-alpha) r^2 sin theta d r d phi d theta = lim_(epsilon -> 0) integral_0^(2pi) d phi integral_0^pi sin theta d theta integral_epsilon^1 r^(2 - alpha) d r = lim_(epsilon -> 0) 2pi dot 2 integral_epsilon^1 r^(2 - alpha) d r $

Радиальный интеграл:
- При $alpha != 3$:
  $ integral_epsilon^1 r^(2 - alpha) d r = lr([r^(3 - alpha)/(3 - alpha)])_epsilon^1 = (1 - epsilon^(3 - alpha))/(3 - alpha) $
- При $alpha = 3$:
  $ integral_epsilon^1 1/r d r = -ln(epsilon) $

Тогда значение предела равно:
$ lim_(epsilon -> 0) 4pi (1 - epsilon^(3 - alpha))/(3 - alpha) = cases(
  (4pi)/(3 - alpha) "," & 3 - alpha > 0 quad (alpha < 3),
  infinity "," & 3 - alpha < 0 quad (alpha > 3)
) $
При $alpha = 3$ предел равен $lim_(epsilon -> 0) (-4pi ln epsilon) = infinity$.

*Вывод:* Интеграл сходится тогда и только тогда, когда $alpha < 3$.

== Признаки сходимости

+ *Абсолютная сходимость:* Несобственный интеграл $integral_E f(x) d x$ называется *абсолютно сходящимся*, если сходится интеграл от модуля функции $integral_E |f(x)| d x$. Из абсолютной сходимости всегда следует обычная сходимость интеграла.
+ *Монотонный признак:*
  Если $|f(x)| <= g(x)$ на $E$. Если несобственный интеграл $integral_E g(x) d x$ сходится, то интегралы $integral_E |f(x)| d x$ и $integral_E f(x) d x$ также сходятся (причем абсолютно).
