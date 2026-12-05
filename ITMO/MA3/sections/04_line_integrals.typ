#import "../requirements.typ": *
#import "../common.typ": *

= Криволинейные интегралы
*Способы задания кривых и дифференциал дуги*

Пусть $L$ — непрерывная кусочно-гладкая кривая (в каждой точке, за исключением конечного числа точек излома, существует касательная).

Кривые в пространстве и на плоскости задаются следующими способами:
1. *На плоскости* ($RR^2$):
  - Явное задание: $y = y(x), quad x in [a, b]$;
  - Параметрическое задание: $cases(x = x(t), y = y(t)), quad t in [alpha, beta]$;
  - В полярных координатах: $rho = rho(phi), quad phi in [phi_1, phi_2]$.
2. *В пространстве* ($RR^3$):
  - Параметрическое задание: $cases(x = x(t), y = y(t), z = z(t)), quad t in [t_1, t_2]$;
  - Пересечение двух поверхностей: $cases(F_1(x, y, z) = 0, F_2(x, y, z) = 0)$.

*Дифференциал дуги кривой* $d l$:

#grid(
  columns: (auto, 1fr),
  gutter: 1em,
  align: horizon,

  figure(
    canvas(length: 0.65cm, {
      import draw: *

      // Оси координат
      line((-0.3, 0), (5.6, 0), mark: (end: ">", fill: black), name: "x-axis")
      content((5.5, -0.35), $x$)
      line((0, -0.3), (0, 4.2), mark: (end: ">", fill: black), name: "y-axis")
      content((-0.35, 4.0), $y$)
      content((-0.25, -0.3), $0$)

      // Более выпуклая вниз кривая L: y = 0.28*(x - 1.1)^2 + 0.5
      let f(x) = 0.28 * calc.pow(x - 1.1, 2) + 0.5
      
      let pts = ()
      for i in range(0, 41) {
        let x = 0.6 + i * 0.1
        pts.push((x, f(x)))
      }
      line(..pts, stroke: 1.6pt + blue)
      content((3.95, 3.7), text(fill: blue)[$L$])

      // Концы кривой A и B (отодвинуты от точек)
      circle((0.6, f(0.6)), radius: 2pt, fill: black)
      content((0.35, f(0.6) + 0.35), $A$)
      circle((4.6, f(4.6)), radius: 2pt, fill: black)
      content((4.95, f(4.6) + 0.15), $B$)

      // Расширенный участок разбиения
      let (x1, x2, xm) = (1.6, 3.7, 2.65)
      let (y1, y2, ym) = (f(x1), f(x2), f(xm))

      circle((xm, ym), radius: 2.2pt, fill: black)
      content((xm - 1.25, ym + 0.45), $M_i (x_i, y_i)$)

      // Проекции точки M_i на оси
      line((xm, 0), (xm, ym), stroke: (paint: gray, dash: "dotted"))
      line((0, ym), (xm, ym), stroke: (paint: gray, dash: "dotted"))
      content((xm, -0.35), $x_i$)
      content((-0.35, ym), $y_i$)

      // Дифференциальный треугольник (dx, dy, dl)
      line((x1, y1), (x2, y1), stroke: (paint: green.darken(20%), dash: "dashed"))
      line((x2, y1), (x2, y2), stroke: (paint: green.darken(20%), dash: "dashed"))
      line((x1, y1), (x2, y2), stroke: 1.3pt + red)

      content(((x1 + x2) / 2, y1 - 0.3), text(fill: green.darken(20%))[$d x$])
      content((x2 + 0.4, (y1 + y2) / 2), text(fill: green.darken(20%))[$d y$])
      content(((x1 + x2) / 2 + 0.15, (y1 + y2) / 2 + 0.65), text(fill: red)[$d l$])
    }),
  ),

  [
    - На плоскости ($RR^2$): $d l = sqrt((d x)^2 + (d y)^2)$;
    - В пространстве ($RR^3$): $d l = sqrt((d x)^2 + (d y)^2 + (d z)^2)$.
  ],
)

Криволинейные интегралы бывают двух родов в зависимости от характера подынтегральной функции:
1. *Криволинейный интеграл I рода* — от скалярной функции $f(x, y)$ или $f(x, y, z)$ по длине дуги кривой;
2. *Криволинейный интеграл II рода* — от векторной функции $arrow(A)(x, y, z)$ по координатам (работа векторного поля).

== Криволинейный интеграл I рода (по длине дуги)

Пусть на кривой $L = overparen(A B)$ определена непрерывная скалярная функция $f(x, y)$.

Разобьем кривую $L$ точками на $n$ элементарных дуг с длинами $Delta l_i$ ($i = 1, dots, n$). На каждой дуге выберем точку $M_i(x_i, y_i)$ и составим интегральную сумму $sigma = sum_(i=1)^n f(x_i, y_i) Delta l_i$.

$Blue(underline("Определение:"))$ *Криволинейным интегралом I рода* называется предел интегральной суммы при стремлении к нулю максимальной длины элементарных дуг $lambda = max Delta l_i -> 0$:
$ integral_L f(x, y) d l = lim_(n -> infinity \ lambda -> 0) sum_(i=1)^n f(x_i, y_i) Delta l_i $

#Box[ $f(x, y) equiv 1$, то интеграл равен *длине дуги кривой*: $integral_L d l = |overparen(A B)| $ ]

*Вычисление криволинейного интеграла I рода*

- *Явное задание* $y = y(x), x in [a, b]$: $d l = sqrt(1 + (y'(x))^2) d x$,
  $ integral_L f(x, y) d l = integral_a^b f(x, y(x)) sqrt(1 + (y'(x))^2) d x $
- *Параметрическое задание на плоскости* $x = x(t), y = y(t), t in [alpha, beta]$: $d l = sqrt((x'_t)^2 + (y'_t)^2) d t$,
  $ integral_L f(x, y) d l = integral_alpha^beta f(x(t), y(t)) sqrt((x'_t)^2 + (y'_t)^2) d t $
- *Полярные координаты* $rho = rho(phi), phi in [phi_1, phi_2]$: $d l = sqrt(rho^2 + (rho'_phi)^2) d phi$,
  $ integral_L f(x, y) d l = integral_(phi_1)^(phi_2) f(rho cos phi, rho sin phi) sqrt(rho^2 + (rho'_phi)^2) d phi $
- *Параметрическое задание в пространстве* $x = x(t), y = y(t), z = z(t), t in [t_1, t_2]$:
  $ integral_L f(x, y, z) d l = integral_(t_1)^(t_2) f(x(t), y(t), z(t)) sqrt((x'_t)^2 + (y'_t)^2 + (z'_t)^2) d t $

#Box[ величина интеграла I рода *не зависит от направления обхода (ориентации)* кривой:
  $ integral_(overparen(A B)) f d l = integral_(overparen(B A)) f d l $
]

#underline("Пример:") Вычислить $integral_L z^2 d l$ вдоль винтовой линии $L: cases(x = a cos t, y = a sin t, z = b t), quad a, b = "const", quad t in [0, 3]$.
$ d l = sqrt((-a sin t)^2 + (a cos t)^2 + b^2) d t = sqrt(a^2 + b^2) d t $
$ integral_L z^2 d l = integral_0^3 (b t)^2 sqrt(a^2 + b^2) d t = b^2 sqrt(a^2 + b^2) lr([t^3/3])_0^3 = 9 b^2 sqrt(a^2 + b^2) $

#pagebreak()

== Криволинейный интеграл II рода (по координатам)

Пусть вдоль ориентированной кривой $L$ задано непрерывное векторное поле:
$ arrow(A)(x, y, z) = P(x, y, z) arrow(i) + Q(x, y, z) arrow(j) + R(x, y, z) arrow(k) quad quad P, Q, R "скалярные функции" $ 
$arrow(tau)$ -- единичный вектор касательной к кривой, направленный в сторону обхода кривой. Векторный элемент дуги:
$ d arrow(l) = arrow(tau) d l = d x arrow(i) + d y arrow(j) + d z arrow(k) $

$Blue(underline("Определение:"))$ *Криволинейным интегралом II рода* от векторного поля $arrow(A)$ вдоль кривой $L$ называется:
$ integral_L (arrow(A), d arrow(l)) = integral_L P d x + Q d y + R d z $

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: (center + horizon, left + horizon),
  [
    #canvas(length: 1.3cm, {
      import draw: *

      // Трёхмерные оси координат (как в конспекте)
      line((0, 0), (-0.75, -0.55), stroke: 0.8pt, mark: (end: "stealth", fill: black))
      content((-0.85, -0.6), [$x$], anchor: "north-east")

      line((0, 0), (1.7, 0), stroke: 0.8pt, mark: (end: "stealth", fill: black))
      content((1.8, 0), [$y$], anchor: "west")

      line((0, 0), (0, 1.8), stroke: 0.8pt, mark: (end: "stealth", fill: black))
      content((0, 1.9), [$z$], anchor: "south")

      // Ориентированная кривая L
      bezier(
        (0.35, 0.55), (1.85, 1.55),
        (0.85, 1.25), (1.35, 0.75),
        stroke: 1.3pt + blue,
        mark: (end: "stealth", fill: blue)
      )
      content((1.95, 1.6), [$L$], anchor: "west")

      // Единичный касательный вектор tau (и элемент дуги dl)
      line(
        (0.78, 0.94), (1.38, 1.38),
        stroke: 1.1pt + red,
        mark: (end: "stealth", fill: red)
      )
      content((0.95, 1.35), [$arrow(tau)$], anchor: "south-east")
      content((1.35, 0.95), [$d arrow(l) = arrow(tau) d l$], anchor: "north-west")
    })
  ],
  [
    *Свойства интеграла II рода:*
    1. *Зависимость от ориентации:* при смене направления обхода интеграл меняет знак:
      $ integral_(overparen(A B)) (arrow(A), d arrow(l)) = - integral_(overparen(B A)) (arrow(A), d arrow(l)) $
      так как $underbrace(integral_(overparen(B A)) (arrow(A), d arrow(l)), "Кр. интеграл II рода") = underbrace(integral_(overparen(A B)) (arrow(A), d arrow(l)) d l, "Кр. интеграл I рода") = - integral_(overparen(A B)) (arrow(A), - arrow(tau)) d l = - integral_(overparen(B A)) (arrow(A), d arrow(l)) $
    2. *Аддитивность по кривой:*
      $ integral_(L_1 union L_2) (arrow(A), d arrow(l)) = integral_(L_1) (arrow(A), d arrow(l)) + integral_(L_2) (arrow(A), d arrow(l)) $
  ]
)

*Вычисление через параметризацию*

Если кривая задана параметрически $x = x(t), y = y(t), z = z(t)$ при $t$ от $t_1$ (соответствует начальной точке $A$) до $t_2$ (конечной точке $B$):
$ integral_L P d x + Q d y + R d z = integral_(t_1)^(t_2) [P(x(t), y(t), z(t)) x'_t + Q(x(t), y(t), z(t)) y'_t + R(x(t), y(t), z(t)) z'_t] d t $

*Примеры зависимости и независимости от траектории*

#underline("Пример 1 (интеграл зависит от траектории):") Вычислить $integral_L x^2 d x + x y d y$ от точки $(0, 0)$ до $(1, 1)$.
- Вдоль прямой $L_1: y = x, quad d y = d x$:
  $ integral_0^1 (x^2 + x dot x) d x = integral_0^1 2 x^2 d x = 2/3 $
- Вдоль параболы $L_2: y = x^2, quad d y = 2 x d x$:
  $ integral_0^1 (x^2 + x dot x^2 dot 2x) d x = integral_0^1 (x^2 + 2x^4) d x = lr([x^3/3 + (2x^5)/5|])_0^1 = 1/3 + 2/5 = 11/15 $
Поскольку $2/3 = 10/15 != 11/15$, значение интеграла *зависит от пути интегрирования*.

#underline("Пример 2 (интеграл не зависит от траектории):") Вычислить $integral_L x^2 y d x + x^3/3 d y$ от $(0, 0)$ до $(1, 1)$.
- Вдоль прямой $L_1: y = x, quad d y = d x$:
  $ integral_0^1 (x^3 + x^3/3) d x = 4/3 integral_0^1 x^3 d x = 4/3 dot 1/4 = 1/3 $
- Вдоль параболы $L_2: y = x^2, quad d y = 2 x d x$:
  $ integral_0^1 (x^2 dot x^2 + x^3/3 dot 2x) d x = integral_0^1 (x^4 + 2/3 x^4) d x = 5/3 integral_0^1 x^4 d x = 5/3 dot 1/5 = 1/3 "Значения совпали!" $

== Формула Грина

#theorem("Формула Грина")[
  Пусть функции $P(x, y)$ и $Q(x, y)$ вместе со своими частными производными непрерывны в замкнутой ограниченной области $D$, ограниченной кусочно-гладким контуром $L = partial D$. Тогда:
  $ oint_L P d x + Q d y = iint_D ((partial Q)/(partial x) - (partial P)/(partial y)) d x d y $
  где обход контура $L$ совершается в положительном направлении (против часовой стрелки, так что область $D$ остается слева).
]

#text(navy.darken(10%))[*Доказательство:*]\
#grid(
  columns: (auto, 1fr),
  gutter: 1.5em,
  align: (top, horizon),

  canvas(length: 0.95cm, {
    import draw: *

    // Оси координат
    line((-0.3, 0), (3.4, 0), mark: (end: ">", fill: black), stroke: 0.8pt)
    line((0, -0.3), (0, 3.0), mark: (end: ">", fill: black), stroke: 0.8pt)

    // Границы a, b, c, d (пунктир)
    line((0.5, 0), (0.5, 1.5), stroke: (dash: "dashed", paint: gray))
    line((2.7, 0), (2.7, 1.5), stroke: (dash: "dashed", paint: gray))
    line((0, 0.55), (1.6, 0.55), stroke: (dash: "dashed", paint: gray))
    line((0, 2.35), (1.6, 2.35), stroke: (dash: "dashed", paint: gray))

    content((0.5, -0.25), text(size: 9pt)[$a$])
    content((2.7, -0.25), text(size: 9pt)[$b$])
    content((-0.25, 0.55), text(size: 9pt)[$c$])
    content((-0.25, 2.35), text(size: 9pt)[$d$])

    // Область D (эллипс для наглядности)
    circle((1.6, 1.45), radius: (1.1, 0.9), name: "D", fill: blue.transparentize(90%), stroke: 1pt + navy)
    content((1.6, 1.45), text(size: 11pt, weight: "bold")[$D$])

    // Точки A, B, C, E
    circle((0.5, 1.45), radius: 1.5pt, fill: red, stroke: none)
    content((0.3, 1.45), text(size: 8pt, fill: red)[$A$])

    circle((1.6, 2.35), radius: 1.5pt, fill: red, stroke: none)
    content((1.6, 2.6), text(size: 8pt, fill: red)[$B$])

    circle((2.7, 1.45), radius: 1.5pt, fill: red, stroke: none)
    content((2.9, 1.45), text(size: 8pt, fill: red)[$C$])

    circle((1.6, 0.55), radius: 1.5pt, fill: red, stroke: none)
    content((1.6, 0.3), text(size: 8pt, fill: red)[$E$])

    // Подписи кривых y1(x), y2(x) и контура L
    content((2.4, 2.55), text(size: 8.5pt, fill: red)[$y_1(x)$])
    content((2.4, 0.35), text(size: 8.5pt, fill: red)[$y_2(x)$])
    content((3.1, 2.1), text(size: 9pt)[$L$])

    // Стрелки обхода против часовой стрелки
    arc((2.55, 1.85), start: 25deg, stop: 65deg, radius: (1.1, 0.9), mark: (end: ">"), stroke: 1pt + navy)
    arc((0.65, 1.05), start: 205deg, stop: 245deg, radius: (1.1, 0.9), mark: (end: ">"), stroke: 1pt + navy)
  }),
  // Пояснение рядом со схемой
  [

    Область $D$ ограничена снизу кривой $y = y_2(x)$ (дуга $A E C$), а сверху — кривой $y = y_1(x)$ (дуга $A B C$), где $a <= x <= b$.
  ]
)
Вычислим интеграл $I_1$:
$ I_1 = iint_D (partial P)/(partial y) d x d y = integral_a^b d x integral_(y_2(x))^(y_1(x)) (partial P)/(partial y) d y = integral_a^b [P(x, y_1(x)) - P(x, y_2(x))] d x $
$ = - integral_b^a P(x, y_1(x)) d x - integral_a^b P(x, y_2(x)) d x = - (underbrace(integral_(A B C) P(x, y) d x, "по верхней дуге") + underbrace(integral_(C E A) P(x, y) d x, "по нижней дуге")) = - oint_L P(x, y) d x $

$ "Аналогично" I_2 = iint_D (partial Q)/(partial x) d x d y = oint_L Q(x, y) d y $

$ I_2 - I_1 = oint_L P d x + Q d y = iint_D ((partial Q)/(partial x) - (partial P)/(partial y)) d x d y quad qed $

*Условия независимости интеграла II рода от пути интегрирования*

#[
  #show math.equation.where(block: true): set block(above: 0.5em, below: 0.5em) // Уменьшаем отступы до и после выключных формул
  #set enum(spacing: 0.45em) // Уменьшаем расстояние между пунктами списка
  #set par(leading: 0.5em)

  #theorem[][
  Следующие четыре утверждения *эквивалентны*:
  1. Во всей односвязной области $D$ выполняется равенство:
    $ (partial P)/(partial y) = (partial Q)/(partial x) $
  2. Интеграл по любому замкнутому контуру $C subset D$ равен нулю:
    $ oint_C P d x + Q d y = 0 $
  3. Криволинейный интеграл $integral_(A B) P d x + Q d y$ не зависит от пути, соединяющего точки $A$ и $B$;
  4. Подынтегральное выражение является полным дифференциалом некоторой функции $u(x, y)$:
    $ P d x + Q d y = d u = (partial u)/(partial x) d x + (partial u)/(partial y) d y $
  ]
]

#Block[
  *Теорема Шварца о равенстве смешанных производных:*
  Так как $P = (partial u)/(partial x)$ и $Q = (partial u)/(partial y)$, то $(partial P)/(partial y) = (partial^2 u)/(partial y partial x)$ и $(partial Q)/(partial x) = (partial^2 u)/(partial x partial y)$. При непрерывности смешанных производных они равны.
]

*Восстановление функции по ее полному дифференциалу*

#Block[
  *Применение в теории поля:* нахождение потенциала $u(x, y)$ по его градиенту $vec(A) = grad u$.
]

#underline("Пример:") Найти функцию $u(x, y)$, если ее полный дифференциал равен:
$ d u = (e^y + x) d x + (x e^y - 2y) d y $
Здесь $P = e^y + x$, $Q = x e^y - 2y$.
Проверим условие: $(partial P)/(partial y) = e^y$, $(partial Q)/(partial x) = e^y$ — условие выполнено.

*1 способ (интегрирование по ломаной):*

#grid(
  columns: (auto, 1fr),
  gutter: 1.5em,
  align: (top, horizon),

  canvas(length: 1.3cm, {
    import draw: *

    // Оси координат
    line((-0.3, 0), (3.4, 0), mark: (end: ">", fill: black), stroke: 0.8pt)
    line((0, -0.3), (0, 3.0), mark: (end: ">", fill: black), stroke: 0.8pt)

    content((3.4, -0.22), text(size: 9.5pt)[$x$])
    content((-0.22, 3.0), text(size: 9.5pt)[$y$])

    // Проекции на оси (пунктир)
    line((0.7, 0), (0.7, 0.9), stroke: (dash: "dashed", paint: gray))
    line((2.5, 0), (2.5, 0.9), stroke: (dash: "dashed", paint: gray))
    line((0, 0.9), (0.7, 0.9), stroke: (dash: "dashed", paint: gray))
    line((0, 2.3), (2.5, 2.3), stroke: (dash: "dashed", paint: gray))

    // Подписи координат x1, x2, y1, y2
    content((0.7, -0.22), text(size: 9.5pt)[$x_1$])
    content((2.5, -0.22), text(size: 9.5pt)[$x_2$])
    content((-0.25, 0.9), text(size: 9.5pt)[$y_1$])
    content((-0.25, 2.3), text(size: 9.5pt)[$y_2$])

    // Ломаный путь A -> C -> B (пунктиром)
    line((0.7, 0.9), (2.5, 0.9), (2.5, 2.3), stroke: (dash: "dashed", paint: red, thickness: 1.1pt))

    // Кривая из A в B
    bezier((0.7, 0.9), (2.5, 2.3), (0.4, 2.0), (1.6, 2.0), stroke: 1.1pt + navy)

    // Точки A, B, C
    circle((0.7, 0.9), radius: 1.8pt, fill: red, stroke: none)
    content((0.7, 0.68), text(size: 9pt, fill: red)[$A$])

    circle((2.5, 0.9), radius: 1.8pt, fill: red, stroke: none)
    content((2.72, 0.78), text(size: 9pt, fill: red)[$C$])

    circle((2.5, 2.3), radius: 1.8pt, fill: red, stroke: none)
    content((2.72, 2.3), text(size: 9pt, fill: red)[$B$])
  }),

  // Весь текст и расчеты справа от схемы
  [
    Наиболее простой путь из точки $A$ в точку $B$ — ломаная с участками, параллельными осям координат: $A (0, 0)$ и $B (x, y)$.

    - На звене $M_0 A$: $y = 0, d y = 0$, $x$ меняется от $0$ до $x$:
      $ integral_0^x (e^0 + t) d t = integral_0^x (1 + t) d t = x + x^2/2 $
    - На звене $A M$: $x = "const", d x = 0$, $y$ меняется от $0$ до $y$:
      $ integral_0^y (x e^t - 2t) d t = lr([x e^t - t^2])_0^y = x e^y - x - y^2 $

    $ u(x, y) = (x + x^2/2) + (x e^y - x - y^2) + C = x^2/2 + x e^y - y^2 + C $
  ]
)

*2 способ (последовательное интегрирование):* _(прошлый семестр)_
1. Интегрируем по $x$, считая $y = "const"$:
  $ (partial u)/(partial x) = x + e^y quad => quad u(x, y) = integral (x + e^y) d x = x^2/2 + x e^y + psi(y) $
2. Дифференцируем полученное выражение по $y$:
  $ (partial u)/(partial y) = x e^y + psi'(y) $
  Приравниваем к заданному $Q(x, y) = x e^y - 2y$:
  $ x e^y + psi'(y) = x e^y - 2y quad => quad psi'(y) = -2y quad => quad psi(y) = -y^2 + C $
Окончательно получаем: $u(x, y) = x^2/2 + x e^y - y^2 + C$.

*Обобщение на трехмерное пространство $RR^3$*

$integral_L P d x + Q d y + R d z$, где $cases(P = P(x, y, z), Q = Q(x, y, z), R = R(x, y, z))$

Пусть $d u = P d x + Q d y + R d z$. По определению полного дифференциала:
$ d u = (partial u)/(partial x) d x + (partial u)/(partial y) d y + (partial u)/(partial z) d z $

Тогда:
$ P = (partial u)/(partial x) => (partial^2 u)/(partial x partial y) = (partial P)/(partial y) quad Q = (partial u)/(partial y) => (partial^2 u)/(partial x partial y) = (partial Q)/(partial x) quad R = (partial u)/(partial z) $

#grid(
  columns: (auto, auto, auto),
  align: horizon,
  gutter: 10pt,
  box(stroke: 0.7pt, inset: 8pt)[
    $ (partial P)/(partial y) = (partial^2 u)/(partial x partial y) = (partial Q)/(partial x) \
      (partial P)/(partial z) = (partial^2 u)/(partial x partial z) = (partial R)/(partial x) \
      (partial Q)/(partial z) = (partial^2 u)/(partial y partial z) = (partial R)/(partial y) $
  ],
  $<=>$,
  $ integral.cont_L P d x + Q d y + R d z = 0 quad <=> quad integral_(L_(A B)) P d x + Q d y + R d z "не зависит от пути" $
)

== Приложения криволинейных интегралов

+ *Вычисление площади плоской фигуры:*
  По формуле Грина при $(partial Q)/(partial x) - (partial P)/(partial y) = 1$:
  $ S_D = iint_D d x d y = 1/2 oint_L x d y - y d x = oint_L x d y = - oint_L y d x $

  #Comment[
    Запишем формулу Грина:
    $ oint_C P d x + Q d y = iint_D ((partial Q)/(partial x) - (partial P)/(partial y)) d x d y $

    Мы знаем, что $iint_D d x d y = S_D$. Тогда, если подобрать функции $P$ и $Q$ относительно границы так, чтобы выполнялось условие $(partial Q)/(partial x) - (partial P)/(partial y) = 1$, мы найдём площадь $S_D$\
    Выше приведён один из вариантов выбора функций: $P = -y/2, Q = x/2$.
  ]
+ *Площадь цилиндрической поверхности:*
  Площадь боковой поверхности цилиндра с направляющей $L$ на плоскости $O X Y$ и высотой $z = u(x, y)$ вычисляется криволинейным интегралом I рода:
  $ S = integral_L u(x, y) d l $
