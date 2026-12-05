#import "../requirements.typ": *
#import "../common.typ": *

= Двойной интеграл
== Определение и геометрический смысл

#Block[
   #set text(size: 9pt)
  *Рекомендуемая литература:*
  - Я. С. Бугров, С. М. Никольский — "Дифференциальные уравнения. Кратные интегралы. Ряды. Функции комплексного переменного";
  - Н. С. Пискунов — "Дифференциальное и интегральное исчисления" (том 2);
  - В. А. Зорич — "Математический анализ" (том 2).
]

Пусть в замкнутой ограниченной области $D subset RR^2$ задана непрерывная функция $z = f(x, y)$.

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: horizon,

  figure(
    canvas(length: 1.5cm, {
      import draw: *

      // 1. Функция 3D -> 2D (аксонометрия: x вниз-влево, y вправо, z вверх)
      let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)

      // Гладкая функция поверхности z = f(x, y)
      let f(x, y) = 2.05 + 0.28 * calc.sin(1.8 * x - 0.5) + 0.25 * calc.cos(1.6 * y - 2.5)

      // Точки контура области D в плоскости Oxy (в I октанте)
      let pts-xy = (
        (0.55, 1.75),
        (0.75, 2.75),
        (1.55, 2.85),
        (2.15, 1.95),
        (1.85, 1.00),
        (1.05, 0.95),
      )

      // 2. Оси координат
      let axis-style = (stroke: 0.8pt + black, mark: (end: "stealth", fill: black, size: 0.14))
      line(p(0, 0, 0), p(2.8, 0, 0), ..axis-style)
      content(p(2.9, 0, 0), [$x$], anchor: "north-east")

      line(p(0, 0, 0), p(0, 3.5, 0), ..axis-style)
      content(p(0, 3.6, 0), [$y$], anchor: "west")

      line(p(0, 0, 0), p(0, 0, 3.1), ..axis-style)
      content(p(0, 0, 3.2), [$z$], anchor: "south")

      content(p(-0.12, -0.12, 0.05), [$O$], anchor: "south-east")

      // 3. Область D на плоскости Oxy
      hobby(
        ..pts-xy.map(((x, y)) => p(x, y, 0)),
        close: true,
        stroke: (paint: blue.darken(10%), thickness: 0.9pt, dash: "dashed"),
        fill: blue.lighten(92%),
      )
      content(p(0.95, 1.35, 0), text(fill: blue.darken(30%))[$D$])

      // 4. Боковые образующие цилиндрического тела (для ощущения объёма)
      for (x, y) in ((0.55, 1.75), (1.55, 2.85), (1.85, 1.00)) {
        line(p(x, y, 0), p(x, y, f(x, y)), stroke: (paint: gray.lighten(20%), thickness: 0.5pt, dash: "densely-dotted"))
      }

      // 5. Элементарная площадка Delta S_i в основании
      let (x1, x2) = (1.25, 1.62)
      let (y1, y2) = (1.75, 2.18)
      let (xi, yi) = ((x1 + x2) / 2, (y1 + y2) / 2)
      let zi = f(xi, yi)

      line(
        p(x1, y1, 0), p(x2, y1, 0), p(x2, y2, 0), p(x1, y2, 0),
        close: true,
        stroke: 0.7pt + blue.darken(20%),
        fill: blue.lighten(75%),
      )

      // Точка P_i и выносная подпись без наложения на контур
      circle(p(xi, yi, 0), radius: 0.035, fill: red.darken(10%), stroke: none)
      line(
        p(xi, yi, 0), p(2.15, 2.65, 0),
        stroke: 0.5pt + red.darken(20%),
      )
      content(p(2.18, 2.68, 0), [$P_i (x_i, y_i)$], anchor: "west")

      // 6. Верхняя поверхность z = f(x, y)
      hobby(
        ..pts-xy.map(((x, y)) => p(x, y, f(x, y))),
        close: true,
        stroke: 1.1pt + navy,
        fill: navy.lighten(90%).transparentize(25%),
      )

      // Лёгкие направляющие линии на поверхности, подчёркивающие её изгиб
      hobby(
        ..(0.60, 1.0, 1.4, 1.8, 2.10).map(x => p(x, 1.95, f(x, 1.95))),
        stroke: 0.45pt + navy.lighten(45%),
      )
      hobby(
        ..(1.00, 1.45, 1.95, 2.45, 2.82).map(y => p(1.42, y, f(1.42, y))),
        stroke: 0.45pt + navy.lighten(45%),
      )

      content(p(0.85, 2.85, f(0.85, 2.85)), [$z = f(x, y)$], anchor: "south-west")

      // 7. Элементарный цилиндрический столбик высоты f(x_i, y_i)
      // Заднее ребро — пунктиром, передние — тонкими линиями
      line(p(x1, y1, 0), p(x1, y1, zi), stroke: (paint: navy.lighten(20%), thickness: 0.5pt, dash: "dashed"))
      for (x, y) in ((x2, y1), (x2, y2), (x1, y2)) {
        line(p(x, y, 0), p(x, y, zi), stroke: 0.55pt + navy.lighten(10%))
      }

      // Полупрозрачные передние грани столбика
      line(
        p(x2, y1, 0), p(x2, y2, 0), p(x2, y2, zi), p(x2, y1, zi),
        close: true,
        stroke: none,
        fill: navy.lighten(75%).transparentize(55%),
      )
      line(
        p(x2, y2, 0), p(x1, y2, 0), p(x1, y2, zi), p(x2, y2, zi),
        close: true,
        stroke: none,
        fill: navy.lighten(65%).transparentize(55%),
      )

      // Верхнее основание столбика
      line(
        p(x1, y1, zi), p(x2, y1, zi), p(x2, y2, zi), p(x1, y2, zi),
        close: true,
        stroke: 0.75pt + navy,
        fill: navy.lighten(60%).transparentize(20%),
      )
    })
  ),
  [
    Разобьем область $D$ сеткой линий на $n$ элементарных площадок $Delta S_i$ с площадями $Delta S_i$ ($i = 1, dots, n$). Внутри каждой площадки $Delta S_i$ выберем произвольную точку $P_i (x_i, y_i)$ и составим интегральную сумму:

    $ sigma = sum_(i=1)^n f(x_i, y_i) Delta S_i "интегральная сумма Римана" $

    $ lim_(n -> infinity \ lambda -> 0) sum_(i=1)^n f(x_i, y_i) Delta S_i = iint_D f(x, y) d x d y "двойной интеграл" $
  ]
)

*Измеримость области по Жордану (квадрируемость)*

При разбиении области интегрирования элементарные ячейки на границе имеют криволинейные границы.

#Block[
  *Понятие меры ноль:* Множество точек плоскости имеет *меру ноль*, если его можно покрыть счетным (или конечным) числом прямоугольников, сумма площадей которых может быть сделана сколь угодно малой ($sum Delta S_k < epsilon$ для любого $epsilon > 0$).
]

Рассмотрим разбиение плоскости прямоугольной сеткой с шагом $delta$:
- *Внутренняя мера* $underline(S)$ — сумма площадей элементарных прямоугольников, целиком лежащих строго внутри области $D$.
- *Внешняя мера* $overline(S)$ — сумма площадей всех прямоугольников, имеющих хотя бы одну общую точку с областью $D$ или ее границей $Gamma$.

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: (left + horizon, left + horizon),
  [
    // Левая колонка: компактный и аккуратный чертеж
    #canvas(length: 1.15cm, {
      import draw: *
      
      // 1. Внутренний и граничный квадраты (рисуем под сеткой и контуром)
      rect((1.4, 1.4), (2.1, 2.1), fill: green.lighten(82%), stroke: none)
      rect((2.1, 2.1), (2.8, 2.8), fill: red.lighten(85%), stroke: none)

      // 2. Сетка
      for i in range(0, 6) {
        line((i * 0.7, 0), (i * 0.7, 3.5), stroke: 0.35pt + luma(210))
        line((0, i * 0.7), (3.5, i * 0.7), stroke: 0.35pt + luma(210))
      }

      // 3. Аккуратный замкнутый контур области D
      merge-path(close: true, stroke: 1.1pt + blue.darken(10%), {
        bezier((0.5, 1.8), (2.7, 2.3), (0.8, 3.2), (2.1, 3.1))
        bezier((2.7, 2.3), (2.8, 0.7), (3.3, 1.6), (3.1, 0.9))
        bezier((2.8, 0.7), (0.8, 0.7), (2.1, 0.3), (1.3, 0.4))
        bezier((0.8, 0.7), (0.5, 1.8), (0.3, 1.1), (0.3, 1.5))
      })

      // 4. Обводка выделенных клеток поверх сетки для четкости
      rect((1.4, 1.4), (2.1, 2.1), stroke: 0.6pt + green.darken(20%))
      rect((2.1, 2.1), (2.8, 2.8), stroke: 0.6pt + red.darken(10%))

      // 5. Подписи
      content((1.15, 2.2), text(size: 9pt, fill: blue.darken(20%))[$D$])
      content((1.75, 1.75), text(size: 8.5pt)[$underline(S)$])
      content((2.45, 2.45), text(size: 8.5pt)[$overline(S)$])
      content((3.15, 1.15), text(size: 8.5pt, fill: blue.darken(20%))[$Gamma$], anchor: "west")
    })
  ],
  [
    // Правая колонка: теорема и следствия
    #set par(justify: true, leading: 0.55em)
    #set text(size: 10pt)
    
    #theorem[][
      *Критерий квадрируемости:* Для того чтобы внутренняя мера области совпала с внешней (область была измерима по Жордану), *необходимо и достаточно*, чтобы множество точек границы $Gamma = partial D$ имело меру ноль.
    ]

    #v(0.3em)
    *Следствия для размерностей:*
    - В $RR^2$: граница состоит из конечного числа кусочно-гладких кривых;
    - В $RR^3$: граница состоит из кусочно-гладких поверхностей;
    - В $RR^n$: $n$-мерная мера границы равна нулю.
  ]
)

== Свойства двойного интеграла

+ *Вынесение константы:*
  $ iint_D k f(x, y) d x d y = k iint_D f(x, y) d x d y $
+ *Линейность интеграла:*
  $ iint_D (k_1 f_1(x, y) + k_2 f_2(x, y)) d x d y = k_1 iint_D f_1(x, y) d x d y + k_2 iint_D f_2(x, y) d x d y $
+ *Аддитивность по области:* Если область $D$ разбита на две части $D_1$ и $D_2$, не имеющие общих внутренних точек ($D = D_1 union D_2$):
  $ iint_D f(x, y) d x d y = iint_(D_1) f(x, y) d x d y + iint_(D_2) f(x, y) d x d y $
+ *Сохранение знака (монотонность):* Если во всей области $D$ выполняется $f(x, y) >= 0$, то:
  $ iint_D f(x, y) d x d y >= 0 $
+ *Интегрирование неравенств:* Если во всей области $D$ выполняется $f_1(x, y) >= f_2(x, y)$, то:
  $ iint_D f_1(x, y) d x d y >= iint_D f_2(x, y) d x d y $
+ *Оценка модуля интеграла:*
  $ lr(|iint_D f(x, y) d x d y|) <= iint_D |f(x, y)| d x d y $
+ *Теорема об оценке интеграла:* Если $m <= f(x, y) <= M$ для всех $(x, y) in D$, то:
  $ m S_D <= iint_D f(x, y) d x d y <= M S_D, quad "где" S_D = iint_D d x d y $
  #Block[
    $S_D = iint_D d x d y$ *площадь плоской фигуры* $D$ через двойной интеграл от единичной функции.
  ]
+ *Теорема о среднем значении:* Если функция $f(x, y)$ непрерывна в замкнутой ограниченной квадрируемой области $D$, то:
  $ m <= 1/S_D iint_D f(x, y) d x d y <= M $
  и существует хотя бы одна точка $(xi, eta) in D$ такая, что:
  $ f(xi, eta) = 1/S_D iint_D f(x, y) d x d y quad <=> quad iint_D f(x, y) d x d y = f(xi, eta) S_D $

*Геометрический смысл двойного интеграла*

Двойной интеграл $iint_D f(x, y) d x d y$ от неотрицательной функции $f(x, y) >= 0$ численно равен *объему цилиндрического тела (цилиндроида)*:
- Верхняя граница тела: поверхность $z = f(x, y)$;
- Нижняя граница тела: плоскость $z = 0$ (область $D$ на плоскости $O X Y$);
- Боковая поверхность тела: цилиндрическая поверхность с образующими, параллельными оси $O Z$, и направляющей — границей области $Gamma = partial D$.

== Вычисление двойного интеграла (теорема Фубини)

#Block[
  *Основная идея:* вычисление $n$-мерного кратного интеграла сводится к последовательному вычислению однократных интегралов (повторное интегрирование).
]

#theorem("Теорема Фубини")[
  Если функция $f(x, y)$ непрерывна в замкнутой области $D$, то двойной интеграл равен соответствующему повторному интегралу:
  $ iint_D f(x, y) d x d y = integral_a^b d x integral_(y=u(x))^(y=v(x)) f(x, y) d y = integral_c^d d y integral_(x=phi(y))^(x=psi(y)) f(x, y) d x $
  при условии, что такие повторные интегралы существуют.
]

Области интегрирования бывают двух основных типов:

*1. Область I типа (правильная в направлении оси $O Y$)*

Область ограничена слева и справа прямыми $x = a$ и $x = b$, а снизу и сверху — кривыми $y = u(x)$ и $y = v(x)$ ($u(x) <= v(x)$):
$ D = {(x, y) in RR^2 mid(|) a <= x <= b, quad u(x) <= y <= v(x)} $

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.8em,
  align: (center + horizon, left + horizon),
  [
    #canvas(length: 1.3cm, {
      import draw: *

      // Оси координат с закрашенными стрелками
      line((0, 0), (3.6, 0), stroke: 0.8pt, mark: (end: "triangle", fill: black, size: 0.16))
      content((3.7, 0), [$x$], anchor: "west")
      line((0, 0), (0, 3.2), stroke: 0.8pt, mark: (end: "triangle", fill: black, size: 0.16))
      content((0, 3.3), [$y$], anchor: "south")

      let a = 0.8
      let b = 2.8
      let x0 = 1.75
      let dx = 0.09

      // Задаем функции границ u(x) и v(x)
      let u(x) = 0.25 * calc.pow(x - 1.7, 2) + 0.55
      let v(x) = -0.35 * calc.pow(x - 1.85, 2) + 2.45

      // Вертикальные пунктирные границы
      line((a, 0), (a, 2.8), stroke: (paint: gray, dash: "dashed", thickness: 0.6pt))
      line((b, 0), (b, 2.8), stroke: (paint: gray, dash: "dashed", thickness: 0.6pt))

      // Подписи на оси X
      content((a, 0), [$a$], anchor: "north", padding: 4pt)
      content((x0, 0), [$x$], anchor: "north", padding: 4pt)
      content((b, 0), [$b$], anchor: "north", padding: 4pt)

      // Полоска, верхний и нижний края которой точно совпадают с кривыми
      let strip-steps = 12
      let top-pts = range(0, strip-steps + 1).map(i => {
        let t = (x0 - dx) + 2 * dx * (i / strip-steps)
        (t, v(t))
      })
      let bot-pts = range(0, strip-steps + 1).map(i => {
        let t = (x0 + dx) - 2 * dx * (i / strip-steps)
        (t, u(t))
      })
      line(
        ..top-pts,
        ..bot-pts,
        close: true,
        fill: rgb("#cfe2f3"),
        stroke: 0.6pt + rgb("#1f77b4")
      )

      // Сами графики функций y = u(x) и y = v(x)
      let steps = 60
      let u-pts = range(0, steps + 1).map(i => {
        let t = a + (b - a) * (i / steps)
        (t, u(t))
      })
      let v-pts = range(0, steps + 1).map(i => {
        let t = a + (b - a) * (i / steps)
        (t, v(t))
      })
      line(..u-pts, stroke: 1.3pt + rgb("#1f77b4"))
      line(..v-pts, stroke: 1.3pt + rgb("#1f77b4"))

      // Подписи функций
      content((1.8, 0.42), [$y = u(x)$], anchor: "north")
      content((1.8, 2.58), [$y = v(x)$], anchor: "south")
    })
  ],
  [
    $ iint_D f(x, y) d x d y = integral_a^b d x integral_(u(x))^(v(x)) f(x, y) d y $

    Здесь $limits(integral)_(u(x))^(v(x)) f(x, y) d y$ — внутренний интеграл (по переменной $y$, при этом $x$ считается постоянным параметром), а внешний интеграл берется по переменной $x$ в постоянных пределах от $a$ до $b$.
  ]
)

*2. Область II типа (правильная в направлении оси $O X$)*

Область ограничена снизу и сверху прямыми $y = c$ и $y = d$, а слева и справа — кривыми $x = phi(y)$ и $x = psi(y)$ ($phi(y) <= psi(y)$):
$ D = {(x, y) in RR^2 mid(|) c <= y <= d, quad phi(y) <= x <= psi(y)} $

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.8em,
  align: (center + horizon, left + horizon),
  [
    #canvas(length: 1.3cm, {
      import draw: *

      // Оси координат с закрашенными стрелками
      line((0, 0), (3.8, 0), stroke: 0.8pt, mark: (end: "triangle", fill: black, size: 0.16))
      content((3.9, 0), [$x$], anchor: "west")
      line((0, 0), (0, 3.2), stroke: 0.8pt, mark: (end: "triangle", fill: black, size: 0.16))
      content((0, 3.3), [$y$], anchor: "south")

      let c = 0.8
      let d = 2.8
      let y0 = 1.75
      let dy = 0.09

      // Задаем функции границ phi(y) и psi(y)
      let phi-fn(y) = 0.25 * calc.pow(y - 1.7, 2) + 1.22
      let psi-fn(y) = -0.35 * calc.pow(y - 1.85, 2) + 2.75

      // Горизонтальные пунктирные границы
      line((0, c), (2.95, c), stroke: (paint: gray, dash: "dashed", thickness: 0.6pt))
      line((0, d), (2.95, d), stroke: (paint: gray, dash: "dashed", thickness: 0.6pt))

      // Подписи на оси Y
      content((0, c), [$c$], anchor: "east", padding: 4pt)
      content((0, y0), [$y$], anchor: "east", padding: 4pt)
      content((0, d), [$d$], anchor: "east", padding: 4pt)

      // Полоска, левый и правый края которой точно совпадают с кривыми
      let strip-steps = 12
      let right-pts = range(0, strip-steps + 1).map(i => {
        let t = (y0 - dy) + 2 * dy * (i / strip-steps)
        (psi-fn(t), t)
      })
      let left-pts = range(0, strip-steps + 1).map(i => {
        let t = (y0 + dy) - 2 * dy * (i / strip-steps)
        (phi-fn(t), t)
      })
      line(
        ..right-pts,
        ..left-pts,
        close: true,
        fill: rgb("#cfe2f3"),
        stroke: 0.6pt + rgb("#1f77b4")
      )

      // Сами графики функций x = phi(y) и x = psi(y)
      let steps = 60
      let phi-pts = range(0, steps + 1).map(i => {
        let t = c + (d - c) * (i / steps)
        (phi-fn(t), t)
      })
      let psi-pts = range(0, steps + 1).map(i => {
        let t = c + (d - c) * (i / steps)
        (psi-fn(t), t)
      })
      line(..phi-pts, stroke: 1.3pt + rgb("#1f77b4"))
      line(..psi-pts, stroke: 1.3pt + rgb("#1f77b4"))

      // Подписи функций
      content((0.61, 1.8), [$x = phi(y)$], anchor: "center")
      content((2.87, 1.8), [$x = psi(y)$], anchor: "west")
    })
  ],
  [
    $ iint_D f(x, y) d x d y = integral_c^d d y integral_(phi(y))^(psi(y)) f(x, y) d x $

    Здесь $limits(integral)_(phi(y))^(psi(y)) f(x, y) d x$ — внутренний интеграл (по переменной $x$, при этом $y$ считается постоянным параметром), а внешний интеграл берется по переменной $y$ в постоянных пределах от $c$ до $d$.
  ]
)

#underline("Пример")

#grid(
  columns: (auto, 1fr),
  column-gutter: 0.4em,
  align: (center + horizon, left + horizon),
  [
    #canvas(length: 0.85cm, {
      import draw: *

      // Оси координат
      line((-1.6, 0), (1.4, 0), stroke: 0.8pt, mark: (end: "stealth", fill: black))
      line((0, -1.35), (0, 1.75), stroke: 0.8pt, mark: (end: "stealth", fill: black))
      content((1.4, -0.15), [$x$], anchor: "north")
      content((0.15, 1.75), [$y$], anchor: "west")

      let f-parab(x) = 1.2 - 0.9 * x - 3.0 * x * x
      let f-line(x) = 0.6 * x - 0.3

      let xa = -1.0
      let xb = 0.5

      let poly-pts = ()
      let steps = 40
      for i in range(0, steps + 1) {
        let x = xa + (xb - xa) * (i / steps)
        poly-pts.push((x, f-parab(x)))
      }
      poly-pts.push((xb, f-line(xb)))
      poly-pts.push((xa, f-line(xa)))

      line(..poly-pts, close: true, fill: blue.transparentize(85%), stroke: none)

      // 2. Горизонтальная штриховка
      let y-levels = (-0.6, -0.3, 0.0, 0.3, 0.6, 0.9, 1.15)
      for y in y-levels {
        let disc = calc.sqrt(15.21 - 12.0 * y)
        let x-left = (-0.9 - disc) / 6.0
        let x-right = if y <= 0.0 {
          (y + 0.3) / 0.6
        } else {
          (-0.9 + disc) / 6.0
        }
        line((x-left, y), (x-right, y), stroke: (paint: blue.darken(20%), thickness: 0.5pt))
      }

      // 3. Границы: парабола и секущая прямая
      let curve-pts = range(-110, 68).map(i => {
        let x = i * 0.01
        (x, f-parab(x))
      })
      line(..curve-pts, stroke: 1.1pt + blue)
      line((-1.4, f-line(-1.4)), (1.0, f-line(1.0)), stroke: 1.1pt + blue)

      // 4. Пунктирная проекция точки a и подписи a, b
      line((xa, f-line(xa)), (xa, 0), stroke: (paint: gray, dash: "dashed", thickness: 0.7pt))
      content((xa, 0.12), [$a$], anchor: "south")
      content((xb, -0.35), [$b$], anchor: "north")
    })
  ],
  [
    1. В направлении оси $y$ — *правильная* область 
    2. В направлении оси $x$ — *неправильная* (составная) область (при $y > 0$ и $y < 0$ правая граница задаётся разными функциями).
  ]
)

#pagebreak()

*Разбиение составных (неправильных) областей*

Если область не является правильной в направлении выбранной оси, ее разбивают на конечное число правильных областей.

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.8em,
  align: (center + horizon, left + horizon),
  [
    #canvas(length: 1.3cm, {
      import draw: *

      // Оси координат
      line((-0.2, 0), (3.3, 0), stroke: 0.8pt, mark: (end: "stealth", fill: black), name: "x-axis")
      line((0, -0.2), (0, 2.6), stroke: 0.8pt, mark: (end: "stealth", fill: black), name: "y-axis")
      content((3.3, -0.15), [$x$], anchor: "north")
      content((-0.15, 2.6), [$y$], anchor: "east")

      // Координаты границ
      let xa = 0.8
      let xc = 1.8
      let xb = 2.6

      // Нижняя гладкая граница (единая дуга)
      bezier((xa, 0.7), (xb, 1.1), (1.3, 0.5), (2.1, 0.55), stroke: 1.1pt + blue)

      // Верхняя граница (две вогнутые дуги с изломом в точке x = c)
      bezier((xa, 1.4), (xc, 2.25), (1.3, 1.4), (1.65, 1.75), stroke: 1.1pt + blue)
      bezier((xc, 2.25), (xb, 1.5), (1.95, 1.75), (2.2, 1.45), stroke: 1.1pt + blue)

      // Боковые пунктирные границы от оси OX
      line((xa, 0), (xa, 1.4), stroke: (paint: gray, dash: "dashed", thickness: 0.7pt))
      line((xb, 0), (xb, 1.5), stroke: (paint: gray, dash: "dashed", thickness: 0.7pt))

      // Линия разбиения x = c
      line((xc, 0), (xc, 2.25), stroke: (paint: red, dash: "dashed", thickness: 0.9pt))

      // Подписи на оси OX и названия областей
      content((xa, -0.1), [$a$], anchor: "north")
      content((xc, -0.1), [$c$], anchor: "north")
      content((xb, -0.1), [$b$], anchor: "north")
      content((1.3, 1.1), [$D_1$])
      content((2.2, 1.2), [$D_2$])
    })
  ],
  [
    Пример области, неправильной в направлении оси $O y$. Для вычисления интеграла по области $D$ разбиваем её вертикальной прямой $x = c$ на две правильные области:
    $ iint_D f d x d y = iint_(D_1) f d x d y + iint_(D_2) f d x d y $
  ]
)

== Замена переменных и площадь поверхности

Пусть осуществляется непрерывно дифференцируемое взаимно однозначное преобразование координат:
$ cases(x = x(u, v), y = y(u, v)), quad "где" cases(u = u(x, y), v = v(x, y)) $
переводящее область $Omega$ плоскости $O u v$ в область $D$ плоскости $O x y$.

#theorem[][
  Если определитель Якоби (якобиан) отображения отличен от нуля:
  $ J = (D(x, y))/(D(u, v)) = mat(delim: "|", (partial x)/(partial u), (partial x)/(partial v); (partial y)/(partial u), (partial y)/(partial v)) != 0 $
  то справедлива формула замены переменных:
  $ iint_D f(x, y) d x d y = iint_Omega f(x(u, v), y(u, v)) |J| d u d v $
]

*Полярные координаты*

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5em,
  [
    Связь декартовых и полярных координат:
    $ cases(x = rho cos phi, y = rho sin phi), quad rho >= 0, quad phi in [0, 2pi) $
  ],
  [
    Вычислим якобиан перехода к полярным координатам:
    $ J = mat(delim: "|", (partial x)/(partial rho), (partial x)/(partial phi); (partial y)/(partial rho), (partial y)/(partial phi)) = mat(delim: "|", cos phi, -rho sin phi; sin phi, rho cos phi) = rho cos^2 phi + rho sin^2 phi = rho $
  ]
)
Тогда элементарная площадка в полярных координатах равна $d x d y = rho d rho d phi$, а формула перехода имеет вид:
$ iint_D f(x, y) d x d y = iint_Omega f(rho cos phi, rho sin phi) rho d rho d phi $

#pagebreak()

*Вычисление площади поверхности*

Пусть в пространстве задана гладкая поверхность $sigma$. Задание поверхности бывает двух видов:
1. _Явное задание:_ $z = z(x, y) <=> F(x, y, z) = z(x, y) - z = 0$;
2. _Неявное задание:_ $F(x, y, z) = 0$.

#align(center)[
  #canvas(length: 1.45cm, {
    import draw: *

    // Единая функция 3D -> 2D (x вниз-влево, y вправо, z вверх)
    let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)
    let f(x, y) = 2.05 + 0.26 * calc.sin(1.8 * x - 0.5) + 0.24 * calc.cos(1.6 * y - 2.5)

    // ==========================================
    // ЛЕВАЯ ЧАСТЬ: Общий вид поверхности и области D
    // ==========================================

    // Оси координат
    let axis-style = (stroke: 0.8pt + black, mark: (end: "stealth", fill: black, size: 0.13))
    line(p(0, 0, 0), p(2.6, 0, 0), ..axis-style)
    content(p(2.7, 0, 0), [$x$], anchor: "north-east")

    line(p(0, 0, 0), p(0, 3.2, 0), ..axis-style)
    content(p(0, 3.3, 0), [$y$], anchor: "west")

    line(p(0, 0, 0), p(0, 0, 3.0), ..axis-style)
    content(p(0, 0, 3.1), [$z$], anchor: "south")
    content(p(-0.1, -0.1, 0.05), [$O$], anchor: "south-east")

    // Контур области D на плоскости Oxy
    let pts-xy = (
      (0.55, 1.65),
      (0.75, 2.65),
      (1.55, 2.75),
      (2.10, 1.85),
      (1.80, 0.95),
      (1.00, 0.90),
    )

    hobby(
      ..pts-xy.map(((x, y)) => p(x, y, 0)),
      close: true,
      stroke: (paint: blue.darken(15%), thickness: 0.85pt, dash: "dashed"),
      fill: blue.lighten(93%),
    )
    content(p(1.75, 1.15, 0), text(fill: blue.darken(30%))[$D$])

    // Образующие цилиндра проектирования
    for (x, y) in ((0.55, 1.65), (1.55, 2.75), (2.10, 1.85), (1.00, 0.90)) {
      line(p(x, y, 0), p(x, y, f(x, y)), stroke: (paint: gray, thickness: 0.45pt, dash: "densely-dotted"))
    }

    // Элементарная площадка Delta S_i в области D
    let (x1, x2) = (1.15, 1.55)
    let (y1, y2) = (1.65, 2.10)
    let (xi, yi) = ((x1 + x2) / 2, (y1 + y2) / 2)
    let zi = f(xi, yi)

    line(
      p(x1, y1, 0), p(x2, y1, 0), p(x2, y2, 0), p(x1, y2, 0),
      close: true,
      stroke: 0.75pt + blue.darken(20%),
      fill: blue.lighten(75%),
    )
    // Сдвинули Delta S_i выше и левее, чтобы не задевала границу области D
    content(p(1.05, 1.58, 0), text(size: 9pt, fill: blue.darken(30%))[$Delta S_i$], anchor: "south-east")

    // Верхняя гладкая поверхность sigma
    hobby(
      ..pts-xy.map(((x, y)) => p(x, y, f(x, y))),
      close: true,
      stroke: 1.05pt + navy,
      fill: navy.lighten(92%).transparentize(25%),
    )
    content(p(0.65, 2.55, f(0.65, 2.55)), [$sigma$], anchor: "south-west")

    // Проецирующие линии от Delta sigma_i к Delta S_i
    for (x, y) in ((x1, y1), (x2, y1), (x2, y2), (x1, y2)) {
      line(p(x, y, 0), p(x, y, f(x, y)), stroke: (paint: navy.lighten(20%), thickness: 0.5pt, dash: "dashed"))
    }

    // Криволинейный участок Delta sigma_i на поверхности
    line(
      p(x1, y1, f(x1, y1)),
      p(x2, y1, f(x2, y1)),
      p(x2, y2, f(x2, y2)),
      p(x1, y2, f(x1, y2)),
      close: true,
      stroke: 0.9pt + teal.darken(20%),
      fill: teal.lighten(75%).transparentize(15%),
    )

    // Точка M_i(x_i, y_i, z_i) на участке Delta sigma_i
    circle(p(xi, yi, zi), radius: 0.035, fill: red.darken(10%), stroke: none)
    line(p(xi, yi, zi), p(0.35, 2.15, zi + 0.55), stroke: 0.5pt + red.darken(20%))
    content(p(0.32, 2.18, zi + 0.58), text(size: 9pt)[$M_i(x_i, y_i, z_i)$], anchor: "south")
    content(p(1.10, 1.60, f(1.10, 1.60) + 0.12), text(size: 9pt, fill: teal.darken(30%))[$Delta sigma_i$], anchor: "south-east")

    // ==========================================
    // ПРАВАЯ ЧАСТЬ: Увеличенный элемент (Delta sigma и Delta S)
    // ==========================================
    let shift(pt) = (pt.at(0) + 4.3, pt.at(1))
    let q(x, y, z) = shift(p(x, y, z))

    // Выносные пунктирные линии (связь левого и правого рисунков)
    line(
      p(x2, y2, f(x2, y2)), q(0.0, 0.0, 0.55),
      stroke: (paint: gray.darken(10%), thickness: 0.55pt, dash: "dashed"),
      mark: (end: "stealth", fill: gray.darken(10%), size: 0.1),
    )
    line(
      p(x2, y2, 0), q(1.5, 0.0, 0.55),
      stroke: (paint: gray.darken(10%), thickness: 0.55pt, dash: "dashed"),
      mark: (end: "stealth", fill: gray.darken(10%), size: 0.1),
    )

    // Геометрия площадки (переименовали gamma -> tilt-angle, чтобы не конфликтовало с символом gamma)
    let tilt-angle = 28deg
    let w = 1.5 // ширина по x
    let l = 1.8 // длина по y
    let z0 = 0.55
    let dz = l * calc.tan(tilt-angle)

    // Горизонтальная проекция Delta S
    line(
      q(0, 0, z0), q(w, 0, z0), q(w, l, z0), q(0, l, z0),
      close: true,
      stroke: 0.9pt + blue.darken(20%),
      fill: blue.lighten(82%),
    )
    // Подпись Delta S чуть выше, прямо под передней гранью проекции
    content(q(w + 0.12, l * 0.5, z0), text(fill: blue.darken(30%))[$Delta S = d x d y$], anchor: "north")

    // Вертикальные линии проектирования
    line(q(w, l, z0), q(w, l, z0 + dz), stroke: (paint: gray.darken(20%), thickness: 0.6pt, dash: "dashed"))
    line(q(0, l, z0), q(0, l, z0 + dz), stroke: (paint: gray.darken(20%), thickness: 0.6pt, dash: "dashed"))

    // Наклонная касательная площадка Delta sigma
    line(
      q(0, 0, z0), q(w, 0, z0), q(w, l, z0 + dz), q(0, l, z0 + dz),
      close: true,
      stroke: 1.05pt + teal.darken(20%),
      fill: teal.lighten(80%).transparentize(25%),
    )
    content(q(0.15, l * 0.85, z0 + dz * 0.85), text(fill: teal.darken(35%))[$Delta sigma$], anchor: "south-east")

    // Центр M_i площадки Delta sigma
    let m-pt = q(w / 2, l / 2, z0 + dz / 2)
    circle(m-pt, radius: 0.035, fill: red.darken(10%), stroke: none)
    content((m-pt.at(0) + 0.08, m-pt.at(1) - 0.08), text(size: 9pt)[$M_i$], anchor: "north-west")

    // Вертикаль (направление оси Oz) из точки M_i
    let z-top = (m-pt.at(0), m-pt.at(1) + 1.25)
    line(m-pt, z-top, stroke: (paint: black, thickness: 0.65pt, dash: "densely-dashed"))

    // Вектор нормали n (строго перпендикулярен наклонной плоскости)
    let n-len = 1.25
    let n-tip = (m-pt.at(0) - n-len * calc.sin(tilt-angle), m-pt.at(1) + n-len * calc.cos(tilt-angle))
    line(m-pt, n-tip, stroke: 1.1pt + red.darken(10%), mark: (end: "stealth", fill: red.darken(10%), size: 0.14))
    content(n-tip, text(fill: red.darken(15%))[$arrow(n)$], anchor: "south-east")

    // Дуга угла gamma между вертикалью и нормалью n
    let r-arc = 0.55
    let arc-pts = range(0, 15).map(i => {
      let a = 90deg + tilt-angle * (i / 14)
      (m-pt.at(0) + r-arc * calc.cos(a), m-pt.at(1) + r-arc * calc.sin(a))
    })
    line(..arc-pts, stroke: 0.7pt + black)
    content((m-pt.at(0) - 0.18, m-pt.at(1) + 0.68), text(size: 9pt)[$gamma$], anchor: "south")

    // Знак прямого угла между нормалью n и площадкой Delta sigma
    let s = 0.16
    let u-t = (calc.cos(tilt-angle), calc.sin(tilt-angle))   // вдоль подъёма площадки
    let u-n = (-calc.sin(tilt-angle), calc.cos(tilt-angle))  // вдоль нормали
    let p1 = (m-pt.at(0) + s * u-t.at(0), m-pt.at(1) + s * u-t.at(1))
    let p2 = (p1.at(0) + s * u-n.at(0), p1.at(1) + s * u-n.at(1))
    let p3 = (m-pt.at(0) + s * u-n.at(0), m-pt.at(1) + s * u-n.at(1))
    line(p1, p2, p3, stroke: 0.55pt + gray.darken(30%))

    // Формула опущена ниже (-0.75 по Y), чтобы не пересекаться с Delta S = dx dy
    content((m-pt.at(0) + 0.15, -0.75), [$Delta sigma = (Delta S)/(cos gamma)$])
  })
]

Уравнение касательной плоскости к поверхности $F(x, y, z) = 0$ в точке $M_0(x_0, y_0, z_0)$:
$ F'_x (M) (x - x_0) + F'_y (M) (y - y_0) + F'_z (M) (z - z_0) = 0 $

Вектор нормали к поверхности: $arrow(N) = (F'_x (M), F'_y (M), F'_z (M))$

Его длина равна $|arrow(N)| = sqrt((F'_x)^2 + (F'_y)^2 + (F'_z)^2)$. Косинусы углов, которые составляет вектор нормали с координатными осями, называются *направляющими косинусами*:
$ cos alpha = (F'_x)/(|arrow(N)|), quad cos beta = (F'_y)/(|arrow(N)|), quad cos gamma = (F'_z)/(|arrow(N)|) $
при этом $cos^2 alpha + cos^2 beta + cos^2 gamma = 1$. Орт нормали: $arrow(n)_0 = (cos alpha, cos beta, cos gamma)$.

Связь между элементом площади поверхности $d sigma$ и его проекцией $d S = d x d y$ на плоскость $O X Y$:
$ d S = d sigma cos gamma quad => quad d sigma = (d S)/(|cos gamma|) = (d x d y)/(|cos gamma|) $

Подставляя выражение для $cos gamma$, получаем формулы площади криволинейной поверхности:
- *При неявном задании поверхности* $F(x, y, z) = 0$:
  $ S_sigma = iint_sigma d sigma = iint_D (sqrt((F'_x)^2 + (F'_y)^2 + (F'_z)^2))/(|F'_z|) d x d y $
- *При явном задании поверхности* $z = z(x, y)$ (здесь $F(x, y, z) = z(x, y) - z$, $F'_x = z'_x$, $F'_y = z'_y$, $F'_z = -1$):
  $ S_sigma = iint_D sqrt(1 + (z'_x)^2 + (z'_y)^2) d x d y $
#pagebreak()