#import "../requirements.typ": *
#import "../common.typ": *

= Поверхностные интегралы
== Поверхностный интеграл I рода (по площади)

Пусть на гладкой поверхности $sigma$ задана непрерывная функция $u(x, y, z)$. Разобьём $sigma$ на $n$ элементарных ячеек $Delta sigma_i$ и в каждой выберем точку $M_i(x_i, y_i, z_i)$.

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: horizon,

  // Левая колонка: рисунок
  canvas(length: 1.3cm, {
    import draw: *

    // Единая проекция 3D -> 2D
    let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)
    let f(x, y) = 2.05 + 0.24 * calc.sin(1.8 * x - 0.5) + 0.22 * calc.cos(1.6 * y - 2.5)

    // Оси координат
    let axis-style = (stroke: 0.8pt + black, mark: (end: "stealth", fill: black, size: 0.13))
    line(p(0, 0, 0), p(2.6, 0, 0), ..axis-style)
    content(p(2.7, 0, 0), [$x$], anchor: "north-east")

    line(p(0, 0, 0), p(0, 3.2, 0), ..axis-style)
    content(p(0, 3.3, 0), [$y$], anchor: "west")

    line(p(0, 0, 0), p(0, 0, 3.0), ..axis-style)
    content(p(0, 0, 3.1), [$z$], anchor: "south")
    content(p(-0.1, -0.1, 0.05), [$O$], anchor: "south-east")

    // Границы области разбиения
    let (xmin, xmax) = (0.55, 2.05)
    let (ymin, ymax) = (0.95, 2.75)

    // Проекция D_{xy} на плоскость Oxy
    line(
      p(xmin, ymin, 0), p(xmax, ymin, 0), p(xmax, ymax, 0), p(xmin, ymax, 0),
      close: true,
      stroke: (paint: blue.darken(15%), thickness: 0.85pt, dash: "dashed"),
      fill: blue.lighten(93%),
    )
    content(p(1.85, 2.45, 0), text(fill: blue.darken(30%))[$D_(x y)$])

    // Образующие цилиндра проектирования
    for (x, y) in ((xmin, ymin), (xmax, ymin), (xmax, ymax), (xmin, ymax)) {
      line(p(x, y, 0), p(x, y, f(x, y)), stroke: (paint: gray, thickness: 0.45pt, dash: "densely-dotted"))
    }

    // Сетка разбиения поверхности sigma на ячейки Delta sigma_i
    let nx = 5
    let ny = 6
    let dx = (xmax - xmin) / nx
    let dy = (ymax - ymin) / ny

    for i in range(0, nx) {
      for j in range(0, ny) {
        let x0 = xmin + i * dx
        let x1 = x0 + dx
        let y0 = ymin + j * dy
        let y1 = y0 + dy

        let is-target = (i == 2 and j == 3)
        line(
          p(x0, y0, f(x0, y0)),
          p(x1, y0, f(x1, y0)),
          p(x1, y1, f(x1, y1)),
          p(x0, y1, f(x0, y1)),
          close: true,
          stroke: if is-target { 0.95pt + teal.darken(25%) } else { 0.55pt + navy.lighten(25%) },
          fill: if is-target { teal.lighten(72%) } else { navy.lighten(92%).transparentize(30%) },
        )
      }
    }

    // Криволинейные границы поверхности sigma
    let curve-x(y-val, style) = {
      let pts = range(0, 21).map(k => {
        let x = xmin + (xmax - xmin) * (k / 20)
        p(x, y-val, f(x, y-val))
      })
      line(..pts, stroke: style)
    }
    let curve-y(x-val, style) = {
      let pts = range(0, 21).map(k => {
        let y = ymin + (ymax - ymin) * (k / 20)
        p(x-val, y, f(x-val, y))
      })
      line(..pts, stroke: style)
    }

    curve-y(xmin, (paint: navy, thickness: 0.9pt, dash: "dashed"))
    curve-y(xmax, 1.05pt + navy)
    curve-x(ymin, 1.05pt + navy)
    curve-x(ymax, 1.05pt + navy)

    content(p(xmin, ymin + 0.35, f(xmin, ymin + 0.35) + 0.12), text(fill: navy)[$sigma$], anchor: "south-east")

    // Выделенная ячейка Delta sigma_i и точка M_i(x_i, y_i, z_i)
    let tx0 = xmin + 2 * dx
    let tx1 = tx0 + dx
    let ty0 = ymin + 3 * dy
    let ty1 = ty0 + dy
    let (xi, yi) = ((tx0 + tx1) / 2, (ty0 + ty1) / 2)
    let zi = f(xi, yi)

    let callout-start = p(tx1, ty1, f(tx1, ty1))
    let callout-end = (p(xmin, ymax, f(xmin, ymax)).at(0) + 0.35, zi + 0.25)
    line(callout-start, callout-end, stroke: 0.55pt + teal.darken(25%))
    content((callout-end.at(0) + 0.05, callout-end.at(1)), text(size: 9pt, fill: teal.darken(30%))[$Delta sigma_i$], anchor: "west")

    circle(p(xi, yi, zi), radius: 0.035, fill: red.darken(10%), stroke: none)
    line(p(xi, yi, zi), p(0.35, 2.15, zi + 0.55), stroke: 0.5pt + red.darken(20%))
    content(p(0.32, 2.18, zi + 0.58), text(size: 9pt)[$M_i(x_i, y_i, z_i)$], anchor: "south")
  }),

  // Правая колонка: текст и Box
  [
    $Blue(underline("Определение:"))$ *Поверхностным интегралом I рода* называется предел интегральной суммы при стремлении к нулю максимального диаметра ячеек разбиения $lambda -> 0$:
    $ iint_sigma u(x, y, z) d sigma = lim_(n -> infinity \ lambda -> 0) sum_(i=1)^n u(x_i, y_i, z_i) Delta sigma_i $
  ]
)

    #Box[
      *Частный случай:* при $u(x, y, z) equiv 1$ интеграл равен *площади поверхности* $sigma$:
      $ S_sigma = iint_sigma d sigma $
    ]

*Вычисление поверхностного интеграла I рода*

Пусть гладкая поверхность $sigma: F(x, y, z) = 0$ однозначно проектируется в область $D_(x y)$ на плоскость $O x y$. Вектор нормали $arrow(N) = (F'_x; F'_y; F'_z)$, а его орт:
$ arrow(n) = arrow(N)/(|arrow(N)|) = (F'_x/(|arrow(N)|); F'_y/(|arrow(N)|); F'_z/(|arrow(N)|)) = (cos alpha; cos beta; cos gamma), quad |arrow(N)| = sqrt((F'_x)^2 + (F'_y)^2 + (F'_z)^2) $

#grid(
  columns: (auto, 1fr),
  gutter: 1.2em,
  align: horizon,
  [
    #canvas(length: 1.05cm, {
      import draw: *

      let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)
      let tilt = 28deg
      let (w, l, z0) = (1.3, 1.6, 0.4)
      let dz = l * calc.tan(tilt)

      // Проекция dx dy
      line(
        p(0, 0, z0), p(w, 0, z0), p(w, l, z0), p(0, l, z0),
        close: true,
        stroke: 0.85pt + blue.darken(20%),
        fill: blue.lighten(82%),
      )
      content(p(w + 0.1, l * 0.5, z0), text(size: 8.5pt, fill: blue.darken(30%))[$d x d y$], anchor: "north")

      // Линии проектирования
      line(p(w, l, z0), p(w, l, z0 + dz), stroke: (paint: gray.darken(20%), thickness: 0.55pt, dash: "dashed"))
      line(p(0, l, z0), p(0, l, z0 + dz), stroke: (paint: gray.darken(20%), thickness: 0.55pt, dash: "dashed"))

      // Элемент d sigma
      line(
        p(0, 0, z0), p(w, 0, z0), p(w, l, z0 + dz), p(0, l, z0 + dz),
        close: true,
        stroke: 0.95pt + teal.darken(20%),
        fill: teal.lighten(80%).transparentize(25%),
      )
      content(p(0.1, l * 0.85, z0 + dz * 0.85), text(size: 8.5pt, fill: teal.darken(35%))[$d sigma$], anchor: "south-east")

      // Нормаль n и угол gamma
      let mc = p(w / 2, l / 2, z0 + dz / 2)
      circle(mc, radius: 0.035, fill: red.darken(10%), stroke: none)
      line(mc, (mc.at(0), mc.at(1) + 1.15), stroke: (paint: black, thickness: 0.6pt, dash: "densely-dashed"))

      let n-tip = (mc.at(0) - 1.15 * calc.sin(tilt), mc.at(1) + 1.15 * calc.cos(tilt))
      line(mc, n-tip, stroke: 1.05pt + red.darken(10%), mark: (end: "stealth", fill: red.darken(10%), size: 0.12))
      content(n-tip, text(size: 8.5pt, fill: red.darken(15%))[$arrow(n)$], anchor: "south-east")

      let arc-pts = range(0, 13).map(i => {
        let a = 90deg + tilt * (i / 12)
        (mc.at(0) + 0.5 * calc.cos(a), mc.at(1) + 0.5 * calc.sin(a))
      })
      line(..arc-pts, stroke: 0.65pt + black)
      content((mc.at(0) - 0.14, mc.at(1) + 0.58), text(size: 8.5pt)[$gamma$], anchor: "south")
    })
  ],
  [
    *Связь $d sigma$ с проекциями:*
    $ d sigma dot |cos gamma| = d x d y, quad d sigma dot |cos alpha| = d y d z, quad d sigma dot |cos beta| = d x d z $
    Отсюда $d sigma = (d x d y)/(|cos gamma|)$, где:
    $ |cos gamma| = (|F'_z|)/sqrt((F'_x)^2 + (F'_y)^2 + (F'_z)^2) $
  ]
)

#Box[
  *Неявное задание* $F(x, y, z) = 0$:
  $ iint_sigma u(x, y, z) d sigma = iint_(D_(x y)) u(x, y, z(x, y)) (d x d y)/(|cos gamma|) = iint_(D_(x y)) u(x, y, z(x, y)) (sqrt((F'_x)^2 + (F'_y)^2 + (F'_z)^2))/(|F'_z|) d x d y $
  *Явное задание* $z = z(x, y)$ ($F'_x = -z'_x, F'_y = -z'_y, F'_z = 1$):
  $ iint_sigma u(x, y, z) d sigma = iint_(D_(x y)) u(x, y, z(x, y)) sqrt(1 + (z'_x)^2 + (z'_y)^2) d x d y $
]

== Поверхностный интеграл II рода (по координатам / поток векторного поля)

*Ориентация поверхности*

$Blue(underline("Определение:"))$ Поверхность $sigma$ называется *двусторонней (ориентируемой)*, если при обходе по любому замкнутому контуру, лежащему на поверхности, нормаль к поверхности непрерывно возвращается в исходное положение, не меняя своего направления на противоположное.

#Block[
  *Пример неориентируемой (односторонней) поверхности:* лист (лента) Мёбиуса
]

Выбор определенной стороны поверхности (то есть поля единичных нормалей $arrow(n)_0 = (cos alpha, cos beta, cos gamma)$) называется *ориентацией поверхности*.

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: top,
  [
    Поверхность: $F(x, y, z) = 0$ \
    $arrow(N) = (F'_x, F'_y, F'_z) = grad F - "положительная нормаль" $ \
    $arrow(A) = (P(x, y, z), Q(x, y, z), R(x, y, z)) "векторное поле" $ \
    $arrow(n)_0 = (cos alpha, cos beta, cos gamma) = (F'_x / (|grad F|), F'_y / (|grad F|), F'_z / (|grad F|)) "единичная нормаль" $
  ],
  [
    *Направляющие косинусы:*
    - $alpha = hat((arrow(n)_0, arrow(i)))$ с осью $O X$
    - $beta = hat((arrow(n)_0, arrow(j)))$ с осью $O Y$
    - $gamma = hat((arrow(n)_0, arrow(k)))$ с осью $O Z$
  ]
)

  $Blue(underline("Определение:"))$
  $ lim_(n -> oo) ( sum_(i=1)^n underbrace((arrow(A)(M_i), arrow(n)_i), "пр. вектора на нормаль") Delta sigma_i ) = iint_sigma (arrow(A), arrow(n)_0) d sigma $
  _(поверхность бесконечно тонкая)_

  *Свойства:*
  + Аналогичны свойствам криволинейного интеграла II рода.
  + Если $sigma$ не имеет однозначную проекцию на каждую из осевых плоскостей, разбиваем её на части и складываем.

#Block[
  *Физический смысл:* Пусть $arrow(A)$ — вектор скорости частиц жидкости, $A_(arrow(n))$ — нормальная составляющая вектора $arrow(A)$. Тогда $iint_sigma (arrow(A), arrow(n)_0) d sigma$ — *поток жидкости сквозь поверхность $sigma$* (поток векторного поля).
]

*Вычисление поверхностного интеграла II рода*

#Block[Будем считать так: Поверхностный интеграл II рода $->$ Поверхностный интеграл I рода $->$ двойной интеграл $->$ определенный интеграл]

#Block[Находим координаты нормали, расписываем скалярное произвеление в координатах, получили интеграл I рода...]

+ *Поверхность задана неявно:* $F(x, y, z) = 0$
   $ arrow(n) = arrow("grad") F = (F'_x; F'_y; F'_z) $
   Единичный вектор нормали: $arrow(n)_0 = arrow(n) / (|arrow(n)|) = (cos alpha; cos beta; cos gamma)$.

+ *Поверхность задана явно:* $z = z(x, y)$ (или $z - z(x, y) = 0$)
   $ arrow(N) = (-z'_x; -z'_y; 1) $

#underline("Пример:") Вычислить поток поля $arrow(A) = (x - y) arrow(i) + (x - y) arrow(j) + (y - z) arrow(k)$ сквозь часть плоскости $x + y + 2z - 1 = 0$ в первом октанте ($x, y, z >= 0$) в направлении внешней (верхней) нормали.

*Решение:*

#grid(
  columns: (auto, 1fr),
  column-gutter: 0.9em,
  align: horizon,
  [
    #canvas(length: 0.95cm, {
      import draw: *
      let pA = (-0.8, -0.58)
      let pB = (1.5, 0)
      let pC = (0, 1.0)

      line((0, 0), pA, pB, close: true, fill: luma(220).transparentize(50%), stroke: none)
      line(pA, pB, pC, close: true, fill: blue.transparentize(82%), stroke: 1pt + blue)

      let hidden = (paint: black, thickness: 0.55pt, dash: "dashed")
      line((0, 0), pB, stroke: hidden)
      line((0, 0), pC, stroke: hidden)
      line((0, 0), pA, stroke: hidden)

      let axis-style = (stroke: 0.65pt + black, mark: (end: "stealth", fill: black))
      line(pB, (2.0, 0), ..axis-style)
      content((2.05, 0), [$y$], anchor: "west")
      line(pC, (0, 1.65), ..axis-style)
      content((0, 1.7), [$z$], anchor: "south")
      line(pA, (-1.15, -0.84), ..axis-style)
      content((-1.2, -0.86), [$x$], anchor: "north-east")

      content(pA, [$1$], anchor: "south-east", padding: 2pt)
      content(pB, [$1$], anchor: "north", padding: 2pt)
      content(pC, [$1/2$], anchor: "east", padding: 2pt)
      content((0.25, -0.23), text(size: 7.5pt, fill: gray.darken(40%))[$D_(x y)$])

      let center = (0.23, 0.14)
      line(center, (0.88, 0.98), stroke: 1pt + red, mark: (end: "stealth", fill: red))
      content((0.92, 0.98), text(fill: red)[$arrow(n)_0$], anchor: "south-west")
    })
  ],
  [
    1. *Нормаль и косинус:* $F = x + y + 2z - 1 = 0 => arrow(N) = (1, 1, 2)$, $|arrow(N)| = sqrt(6)$.
       $ arrow(n)_0 = (1/sqrt(6), 1/sqrt(6), 2/sqrt(6)), quad cos gamma = 2/sqrt(6) > 0 $
    2. *Подынтегральная функция* (с учётом $2z = 1 - x - y$):
       $ (arrow(A), arrow(n)_0) = ((x - y) + (x - y) + 2(y - z))/sqrt(6) = (2(x - z))/sqrt(6) ==> ((arrow(A), arrow(n)_0))/(cos gamma) = x - z = (3x + y - 1)/2 $
  ]
)

#v(0.2em)

#grid(
  columns: (auto, 1fr),
  column-gutter: 0.9em,
  align: horizon,
  [
    #canvas(length: 0.95cm, {
      import draw: *
      let axis-style = (stroke: 0.65pt + black, mark: (end: "stealth", fill: black))

      line((-0.15, 0), (1.45, 0), ..axis-style)
      content((1.5, 0), [$x$], anchor: "west")
      line((0, -0.15), (0, 1.45), ..axis-style)
      content((0, 1.5), [$y$], anchor: "south")

      line((0, 0), (1.05, 0), (0, 1.05), close: true, fill: blue.transparentize(82%), stroke: 0.9pt + blue)
      content((1.05, -0.04), [$1$], anchor: "north")
      content((-0.04, 1.05), [$1$], anchor: "east")
      content((0.32, 0.32), text(size: 8pt)[$D_(x y)$])
      content((0.68, 0.72), text(size: 7.5pt)[$y = 1 - x$], anchor: "south-west")
    })
  ],
  [
    3. *Проекция $D_(x y)$:* $0 <= x <= 1$, $0 <= y <= 1 - x$. Переходим к повторному интегралу:
       $ Pi = iint_(D_(x y)) (3x + y - 1)/2 d x d y = 1/2 integral_0^1 d x integral_0^(1-x) (3x + y - 1) d y = 1/2 integral_0^1 lr([(3x - 1)y + y^2/2])_0^(1-x) d x = $
       $ = 1/4 integral_0^1 (-5x^2 + 6x - 1) d x = 1/4 lr([-(5x^3)/3 + 3x^2 - x])_0^1 = 1/4 (-5/3 + 2) = 1/12 $
  ]
)

#v(0.5em)
*Элемент площади $d sigma$ в криволинейных координатах*

// 1. Цилиндрические координаты
#grid(
  columns: (auto, auto),
  column-gutter: 1.5em,
  align: horizon,
  [
    1. *Цилиндрические координаты*:
       $ cases(
         x = rho cos phi,
         y = rho sin phi,
         z = z
       ) quad ==> quad d sigma = rho d phi d z $
  ],
  [
    #canvas(length: 1.2cm, {
      import draw: *
      let axis-style = (stroke: 0.65pt + black, mark: (end: "stealth", fill: black))
      let dashed = (paint: black, thickness: 0.55pt, dash: "dashed")

      // Функция 3D -> 2D проекции
      let R = 1.4
      let proj(r, ph, z) = {
        let x = r * calc.cos(ph)
        let y = r * calc.sin(ph)
        (y - 0.55 * x, z - 0.45 * x)
      }

      let ph1 = 35deg
      let ph2 = 74deg
      let z1 = 0.85
      let z2 = 1.55

      // Оси
      line((0, 0), (0, 2.15), ..axis-style)
      content((0, 2.20), [$z$], anchor: "south")
      line((0, 0), proj(1.85, 0deg, 0), ..axis-style)
      content((-1.05, -0.85), [$x$], anchor: "north-east")
      line((0, 0), proj(1.85, 90deg, 0), ..axis-style)
      content((1.90, 0), [$y$], anchor: "west")

      // Проекция в XOY
      let p1 = proj(R, ph1, 0)
      let p2 = proj(R, ph2, 0)
      line((0, 0), p1, stroke: 0.65pt)
      line((0, 0), p2, stroke: 0.65pt)

      let base-arc = ()
      for i in range(0, 11) {
        let ph = ph1 + (ph2 - ph1) * i / 10
        base-arc.push(proj(R, ph, 0))
      }
      line(..base-arc, stroke: 0.75pt)

      // Дуга угла phi (от оси Ox до первого луча)
      let phi-arc = ()
      for i in range(0, 9) {
        let ph = ph1 * i / 8
        phi-arc.push(proj(0.38 * R, ph, 0))
      }
      //line(..phi-arc, stroke: 0.55pt)
      let mid-phi = proj(0.2 * R, ph1 / 2, 0)
      content(mid-phi, text(size: 7pt)[$phi$], anchor: "north")

      // Дуга угла d(phi) (строго между двумя лучами)
      let dphi-arc = ()
      for i in range(0, 9) {
        let ph = ph1 + (ph2 - ph1) * i / 8
        dphi-arc.push(proj(0.55 * R, ph, 0))
      }
      line(..dphi-arc, stroke: 0.55pt)
      let mid-dphi = proj(0.6 * R, (ph1 + ph2) / 2, 0)
      content(mid-dphi, text(size: 7pt)[$d phi$], anchor: "north-west")

      // Подписи радиуса и дуги в основании
      let mid-r = proj(0.55 * R, ph1, 0)
      content((mid-r.at(0) - 0.04, mid-r.at(1) - 0.04), text(size: 7pt)[$rho$], anchor: "north-east")
      let mid-base = proj(R, (ph1 + ph2) / 2, 0)
      content((mid-base.at(0), mid-base.at(1) - 0.06), text(size: 7pt)[$rho d phi$], anchor: "north")

      // Вертикальные образующие и верхние радиусы из оси Oz
      let b1 = proj(R, ph1, z1)
      let b2 = proj(R, ph2, z1)
      let t1 = proj(R, ph1, z2)
      let t2 = proj(R, ph2, z2)

      line(p1, b1, stroke: dashed)
      line(p2, b2, stroke: dashed)
      line((0, z2), t1, stroke: dashed)
      line((0, z2), t2, stroke: dashed)

      // Площадка d(sigma)
      let patch-pts = (b1, t1)
      for i in range(1, 9) {
        let ph = ph1 + (ph2 - ph1) * i / 8
        patch-pts.push(proj(R, ph, z2))
      }
      patch-pts.push(b2)
      for i in range(1, 9) {
        let ph = ph2 + (ph1 - ph2) * i / 8
        patch-pts.push(proj(R, ph, z1))
      }
      line(..patch-pts, close: true, fill: blue.transparentize(80%), stroke: 0.9pt + blue)

      content((b2.at(0) + 0.06, (b2.at(1) + t2.at(1)) / 2), text(size: 7.5pt)[$d z$], anchor: "west")
      let mid-center = proj(R, (ph1 + ph2) / 2, (z1 + z2) / 2)
      line(mid-center, (1.45, 1.35), stroke: 0.55pt, mark: (start: "circle", size: 1.5pt))
      content((1.48, 1.35), text(size: 8pt)[$d sigma$], anchor: "west")
    })
  ]
)

#v(0.6em)

// 2. Сферические координаты
#grid(
  columns: (auto, auto),
  column-gutter: 1.5em,
  align: horizon,
  [
    2. *Сферические координаты*:
       $ cases(
         x = rho cos phi sin theta,
         y = rho sin phi sin theta,
         z = rho cos theta
       ) quad ==> quad d sigma = rho^2 sin theta d theta d phi $
  ],
  [
    #canvas(length: 1.3cm, {
      import draw: *
      let axis-style = (stroke: 0.65pt + black, mark: (end: "stealth", fill: black))
      let dashed = (paint: black, thickness: 0.55pt, dash: "dashed")

      // Функция 3D -> 2D проекции
      let R = 2.0
      let proj(r, th, ph) = {
        let x = r * calc.sin(th) * calc.cos(ph)
        let y = r * calc.sin(th) * calc.sin(ph)
        let z = r * calc.cos(th)
        (y - 0.55 * x, z - 0.45 * x)
      }

      let ph1 = 42deg
      let ph2 = 75deg
      let th1 = 30deg
      let th2 = 62deg

      // Оси координат
      line((0, 0), (0, 2.25), ..axis-style)
      content((0, 2.30), [$z$], anchor: "south")
      line((0, 0), (-1.15, -0.94), ..axis-style)
      content((-1.20, -0.97), [$x$], anchor: "north-east")
      line((0, 0), (2.15, 0), ..axis-style)
      content((2.20, 0), [$y$], anchor: "west")

      // Проекция сектора в плоскости XOY
      let p1 = proj(R, 90deg, ph1)
      let p2 = proj(R, 90deg, ph2)
      line((0, 0), p1, stroke: 0.65pt)
      line((0, 0), p2, stroke: dashed)

      let base-arc = ()
      for i in range(0, 11) {
        let ph = ph1 + (ph2 - ph1) * i / 10
        base-arc.push(proj(R, 90deg, ph))
      }
      line(..base-arc, stroke: 0.75pt)

      // Дуга угла d(phi) и подпись
      let dphi-arc = ()
      for i in range(0, 9) {
        let ph = ph1 + (ph2 - ph1) * i / 8
        dphi-arc.push(proj(0.45 * R, 90deg, ph))
      }
      line(..dphi-arc, stroke: 0.55pt)
      content((0.62, -0.26), text(size: 7pt)[$d phi$], anchor: "west")

      // Подписи в плоскости XOY
      content((0.20, -0.45), text(size: 7pt)[$rho sin theta$], anchor: "east")
      let mid-base = proj(R, 90deg, (ph1 + ph2) / 2)
      content((mid-base.at(0) - 0.15, mid-base.at(1) - 0.12), text(size: 7pt)[$rho sin theta d phi$], anchor: "north-west")

      // Меридианы сферы
      let mer1 = ()
      let mer2 = ()
      for i in range(0, 19) {
        let th = 90deg * i / 18
        mer1.push(proj(R, th, ph1))
        mer2.push(proj(R, th, ph2))
      }
      line(..mer1, stroke: 0.65pt)
      line(..mer2, stroke: 0.65pt)

      // Пунктирные радиусы из начала координат к площадке
      let t1 = proj(R, th1, ph1)
      let b1 = proj(R, th2, ph1)
      line((0, 0), t1, stroke: dashed)
      line((0, 0), b1, stroke: dashed)

      // Дуга угла d(theta)
      let dth-arc = ()
      for i in range(0, 9) {
        let th = th1 + (th2 - th1) * i / 8
        dth-arc.push(proj(0.42 * R, th, ph1))
      }
      line(..dth-arc, stroke: 0.55pt)
      content((0.16, 0.52), text(size: 7pt)[$d theta$], anchor: "west")

      // Точный контур синей площадки d(sigma)
      let patch-pts = ()
      for i in range(0, 9) {
        let th = th2 + (th1 - th2) * i / 8
        patch-pts.push(proj(R, th, ph1))
      }
      for i in range(1, 9) {
        let ph = ph1 + (ph2 - ph1) * i / 8
        patch-pts.push(proj(R, th1, ph))
      }
      for i in range(1, 9) {
        let th = th1 + (th2 - th1) * i / 8
        patch-pts.push(proj(R, th, ph2))
      }
      for i in range(1, 9) {
        let ph = ph2 + (ph1 - ph2) * i / 8
        patch-pts.push(proj(R, th2, ph))
      }
      line(..patch-pts, close: true, fill: blue.transparentize(80%), stroke: 0.9pt + blue)

      // Подписи сторон площадки
      let mid-left = proj(R, (th1 + th2) / 2, ph1)
      let top-right = proj(R, th1, ph2)
      let mid-center = proj(R, (th1 + th2) / 2, (ph1 + ph2) / 2)

      content((mid-left.at(0) - 0.04, mid-left.at(1)), text(size: 7pt)[$rho d theta$], anchor: "east")
      content((top-right.at(0) + 0.08, top-right.at(1) + 0.04), text(size: 7pt)[$rho sin theta d phi$], anchor: "south-west")

      // Выноска для d(sigma)
      line(mid-center, (1.55, 0.95), stroke: 0.55pt, mark: (start: "circle", size: 1.5pt))
      content((1.58, 0.95), text(size: 8pt)[$d sigma$], anchor: "west")
    })
  ]
)

#[
  #set par(spacing: 0.65em, leading: 0.55em)
  #set list(spacing: 0.45em)
  #show math.equation.where(block: true): set block(above: 0.6em, below: 0.6em)

  == Формула Остроградского-Гаусса

  Пусть замкнутая кусочно-гладкая поверхность $sigma$ ограничивает пространственное тело $V$. Выберем внешнюю нормаль к поверхности.

  #grid(
    columns: (auto, 1fr),
    column-gutter: 1.2em,
    align: horizon,
    [
      #canvas(length: 0.8cm, {
        import draw: *

        // 1. Координатные оси
        let axis-style = (stroke: 0.65pt + black, mark: (end: "stealth", fill: black))
        line((0, 0), (3.1, 0), ..axis-style)
        content((3.15, 0), [$y$], anchor: "west")
        line((0, 0), (0, 2.7), ..axis-style)
        content((0, 2.75), [$z$], anchor: "south")
        line((0, 0), (-1.2, -0.85), ..axis-style)
        content((-1.25, -0.88), [$x$], anchor: "north-east")

        // 2. Параметры цилиндра
        let cx = 1.4
        let y_bot = 0.95
        let y_top = 1.75
        let rx = 0.85
        let ry = 0.25

        // Боковая заливка (поверхность sigma_3)
        merge-path(fill: luma(230).transparentize(40%), stroke: none, {
          arc((cx - rx, y_bot), start: 180deg, stop: 360deg, radius: (rx, ry))
          line((cx + rx, y_bot), (cx + rx, y_top))
          arc((cx + rx, y_top), start: 0deg, stop: -180deg, radius: (rx, ry))
          line((cx - rx, y_top), (cx - rx, y_bot))
        })

        // Нижнее основание
        arc((cx - rx, y_bot), start: 180deg, stop: 360deg, radius: (rx, ry), stroke: 0.75pt + black)
        arc((cx + rx, y_bot), start: 0deg, stop: 180deg, radius: (rx, ry), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))

        // Боковые образующие
        line((cx - rx, y_bot), (cx - rx, y_top), stroke: 0.75pt + black)
        line((cx + rx, y_bot), (cx + rx, y_top), stroke: 0.75pt + black)

        // Верхнее основание
        circle((cx, y_top), radius: (rx, ry), fill: white.transparentize(25%), stroke: 0.75pt + black)

        // 3. Векторы нормалей
        let norm-style = (stroke: 0.9pt + red, mark: (end: "stealth", fill: red))
        
        // n_1 (вверх)
        line((cx, y_top), (cx, y_top + 0.65), ..norm-style)
        content((cx + 0.08, y_top + 0.65), text(fill: red)[$arrow(n)_1$], anchor: "west")

        // n_2 (вниз)
        line((cx, y_bot - 0.12), (cx, y_bot - 0.72), ..norm-style)
        content((cx + 0.08, y_bot - 0.72), text(fill: red)[$arrow(n)_2$], anchor: "west")

        // n_3 (вбок)
        let mid_y = (y_bot + y_top) / 2
        line((cx + rx, mid_y), (cx + rx + 0.65, mid_y), ..norm-style)
        content((cx + rx + 0.7, mid_y), text(fill: red)[$arrow(n)_3$], anchor: "west")

        // 4. Подписи поверхностей и уравнений
        content((cx - 0.35, y_top + 0.02), text(size: 8.5pt)[$sigma_1$])
        content((cx - 0.35, y_bot - 0.05), text(size: 8.5pt)[$sigma_2$])
        content((cx - rx - 0.25, mid_y), text(size: 8.5pt)[$sigma_3$])

        content((cx + rx + 0.1, y_top + 0.2), text(size: 8pt)[$z = f_2(x, y)$], anchor: "south-west")
        content((cx + rx + 0.1, y_bot - 0.2), text(size: 8pt)[$z = f_1(x, y)$], anchor: "north-west")
      })
    ],
    [
      Разобьём тело $V$ на элементарные цилиндры, параллельные оси $O z$. Пусть тело ограничено:
      - снизу — поверхностью $sigma_2: z = f_1(x, y)$ с внешней нормалью $arrow(n)_2$;
      - сверху — поверхностью $sigma_1: z = f_2(x, y)$ с внешней нормалью $arrow(n)_1$;
      - сбоку — цилиндрической поверхностью $sigma_3$ с внешней нормалью $arrow(n)_3$.

      #Block[Хотим связать поверхностный интеграл второго рода с тройным интегралом по схеме: *тройной $arrow.r$ двойной $arrow.r$ поверхностный*]
    ]
  )

  $ iiint_V (partial R)/(partial z) d x d y d z = iint_(D_(x y)) [R(x, y, f_2(x, y)) - R(x, y, f_1(x, y))] d x d y $

  - Для $sigma_1$: орт внешней нормали образует острый угол с осью $O Z$ ($cos gamma_1 > 0$), поэтому $d x d y = cos gamma_1 d sigma$
    $ integral.double_(D_(x y)) R(x, y, f_2(x, y)) d x d y = integral.double_(sigma_1) R(x, y, f_2) cos gamma d sigma $
  - Для $sigma_2$: орт внешней нормали образует тупой угол с осью $O Z$ ($cos gamma_2 < 0$), поэтому $d x d y = - cos gamma_2 d sigma$
    $ integral.double_(D_(x y)) R(x, y, f_1(x, y)) d x d y = - integral.double_(sigma_2) R(x, y, f_1) cos gamma d sigma $
  - Для боковой поверхности $sigma_3$: нормаль перпендикулярна оси $O Z$, $cos gamma_3 = 0$, поток равен нулю

  Подставляем полученные выражения обратно и переходим к *общей внешней нормали* $arrow(n)$ по всей замкнутой поверхности $sigma = sigma_1 union sigma_2 union sigma_3$:
  $ iiint_V (partial R)/(partial z) d x d y d z = iint_(sigma_1) R cos gamma_1 d sigma + iint_(sigma_2) R cos gamma_2 d sigma = oiint_sigma R cos gamma d sigma = oiint_sigma (R arrow(k), arrow(n)_0) d sigma $

  Аналогично для компонент $P$ и $Q$ (складывая все три равенства, получаем теорему Остроградского-Гаусса):
  $ iiint_V (partial P)/(partial x) d V = oiint_sigma (P arrow(i), arrow(n)_0) d sigma, quad iiint_V (partial Q)/(partial y) d V = oiint_sigma (Q arrow(j), arrow(n)_0) d sigma $

  #theorem("Формула Остроградского-Гаусса")[
    Поток непрерывно дифференцируемого векторного поля\ $arrow(A) = P arrow(i) + Q arrow(j) + R arrow(k)$ через замкнутую поверхность $sigma$ в направлении внешней нормали равен тройному интегралу по объему $V$ от дивергенции поля:
    $ oiint_sigma (arrow(A), arrow(n)_0) d sigma = iiint_V ((partial P)/(partial x) + (partial Q)/(partial y) + (partial R)/(partial z)) d x d y d z $
  ]
]

*Дивергенция векторного поля*

$Blue(underline("Определение:"))$ *Дивергенцией* векторного поля $arrow(A) = (P, Q, R)$ называется скалярная функция:
$ divop arrow(A) = (partial P)/(partial x) + (partial Q)/(partial y) + (partial R)/(partial z) $

#Block[
  *Физический смысл дивергенции:*
  Дивергенция $divop arrow(A)$ характеризует *объемную плотность мощности источников или стоков* векторного поля в данной точке:
  - $divop arrow(A) > 0$ — в точке преобладают *источники* поля (жидкость вытекает / поле рождается);
  - $divop arrow(A) < 0$ — в точке преобладают *стоки* поля (жидкость поглощается);
  - $divop arrow(A) = 0$ — источников и стоков нет
]

== Формула Стокса

$ arrow(a)(x, y, z) = P arrow(i) + Q arrow(j) + R arrow(k) $

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.2em,
  align: horizon,
  [
        #canvas(length: 0.8cm, {
      import draw: *

      // 1. Координатные оси
      let axis-style = (stroke: 0.65pt + black, mark: (end: "stealth", fill: black))
      line((0, 0), (3.2, 0), ..axis-style)
      content((3.25, 0), [$y$], anchor: "west")
      line((0, 0), (0, 3.0), ..axis-style)
      content((0, 3.05), [$z$], anchor: "south")
      line((0, 0), (-1.2, -0.85), ..axis-style)
      content((-1.25, -0.88), [$x$], anchor: "north-east")

      // 2. Параметры поверхности и проекции
      let cx = 1.45
      let cy_top = 1.85
      let cy_bot = 0.25
      let rx = 0.9
      let ry = 0.28

      // Проецирующие линии
      let proj-style = (stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
      line((cx - rx, cy_top), (cx - rx, cy_bot), ..proj-style)
      line((cx + rx, cy_top), (cx + rx, cy_bot), ..proj-style)

      // Проекция D_xy на плоскость Oxy
      circle((cx, cy_bot), radius: (rx, ry), fill: luma(220).transparentize(30%), stroke: 0.65pt + black)
      arc((cx - 0.35, cy_bot - 0.25), start: 245deg, stop: 315deg, radius: (rx, ry), stroke: 0.7pt + black, mark: (end: "stealth", fill: black))
      content((cx, cy_bot - 0.55), text(size: 8.5pt)[$D_(x y)$])

      // Купол поверхности sigma (z = f(x, y))
      merge-path(fill: blue.lighten(85%).transparentize(35%), stroke: 0.75pt + black, {
        arc((cx - rx, cy_top), start: 180deg, stop: 0deg, radius: (rx, 0.75))
        arc((cx + rx, cy_top), start: 0deg, stop: -180deg, radius: (rx, ry))
      })

      // Задняя часть контура L (пунктир)
      arc((cx + rx, cy_top), start: 0deg, stop: 180deg, radius: (rx, ry), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))

      // Стрелка направления обхода контура L
      arc((cx - 0.35, cy_top - 0.25), start: 245deg, stop: 315deg, radius: (rx, ry), stroke: 0.85pt + red, mark: (end: "stealth", fill: red))

      // Вектор нормали n_e
      line((cx - 0.1, cy_top + 0.72), (cx - 0.45, cy_top + 1.3), stroke: 0.85pt + red, mark: (end: "stealth", fill: red))
      content((cx - 0.5, cy_top + 1.32), text(fill: red, size: 8.5pt)[$arrow(n)_e$], anchor: "east")

      // Подписи
      content((cx + 0.15, cy_top + 0.85), text(size: 8pt)[$sigma: z = f(x, y)$], anchor: "west")
      content((cx + rx + 0.15, cy_top - 0.05), text(fill: red, size: 8.5pt)[$L$ — контур], anchor: "west")
    })
  ],
  [
    Рассмотрим гладкую ориентированную поверхность $sigma$, заданную $z = f(x, y)$, ограниченную замкнутым контуром $L$, который проецируется в область $D_(x y)$.

    $ integral.cont_L (arrow(a), d arrow(l)) = integral.cont_L P d x + Q d y + R d z $

    #Block[Выведем формулу пошагово, рассмотрев сначала случай, когда $Q = 0$ и $R = 0$.]
  ]
)

$ underbrace(integral.cont_L P d x, "криволинейный интеграл II рода") = underbrace(- iint_(D_(x y)) (partial P)/(partial y) d x d y, "двойной интеграл") = underbrace(- iint_sigma (partial P)/(partial y) cos gamma d sigma, "поверхностный интеграл I рода") $

Учитывая, что на поверхности $sigma$ координата $z = f(x, y)$ зависит от $y$, распишем производную сложной функции $P(x, y, z(x, y))$ по $y$:
$ integral.cont_L P d x = - iint_sigma ((partial P)/(partial y) + (partial P)/(partial z) (partial z)/(partial y)) cos gamma d sigma = - iint_sigma ((partial P)/(partial y) cos gamma + (partial P)/(partial z) (partial z)/(partial y) cos gamma) d sigma $

#Block[
  *Вспомогательные соотношения для нормали $arrow(N) = (-z'_x, -z'_y, 1)$:*
  - Связь элементов площадей: $cos alpha d sigma = d y d z$, $quad cos beta d sigma = d x d z$, $quad cos gamma d sigma = d x d y$.
  - Направляющие косинусы орта нормали:
    $cos alpha = (-z'_x)/abs(arrow(N)), med cos beta = (-z'_y)/abs(arrow(N)), quad cos gamma = 1/abs(arrow(N)) $
  - Отсюда выражаем $(partial z)/(partial y)$:
    $(partial z)/(partial y) = - cos beta dot abs(arrow(N)) quad arrow.r.double quad (partial z)/(partial y) cos gamma = - cos beta dot abs(arrow(N)) dot 1/abs(arrow(N)) = - cos beta $
]

Подставляя $(partial z)/(partial y) cos gamma = - cos beta$, получаем выражение для первой компоненты:
$ integral.cont_L P d x = iint_sigma (-(partial P)/(partial y) cos gamma + (partial P)/(partial z) cos beta) d sigma $

Аналогично:
$ integral.cont_L Q d y = iint_sigma (-(partial Q)/(partial z) cos alpha + (partial Q)/(partial x) cos gamma) d sigma $
$ integral.cont_L R d z = iint_sigma (-(partial R)/(partial x) cos beta + (partial R)/(partial y) cos alpha) d sigma $

Складывая все три равенства, получаем *формулу Стокса в координатной форме*:
$ integral.cont_L P d x + Q d y + R d z = iint_sigma (((partial R)/(partial y) - (partial Q)/(partial z)) cos alpha + ((partial P)/(partial z) - (partial R)/(partial x)) cos beta + ((partial Q)/(partial x) - (partial P)/(partial y)) cos gamma) d sigma $

#Comment(color: rgb("#c0f0d4"))[
  Как запомнить то,что должно стоять под интегралом? 
  _считаем такой определитель и всё_
  $mat(delim: "|", arrow(i), arrow(j), arrow(k); (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); P, Q, R)$
]

*Векторная запись и дифференциальные операторы*

Введём вспомогательный вектор $arrow(b)$ и единичный вектор нормали $arrow(n)_e = (cos alpha, cos beta, cos gamma)$:
$ arrow(b) = ((partial R)/(partial y) - (partial Q)/(partial z), \; (partial P)/(partial z) - (partial R)/(partial x), \; (partial Q)/(partial x) - (partial P)/(partial y)) $

$ integral.cont_L (arrow(a), d arrow(l)) = iint_sigma (arrow(b), arrow(n)_e) d sigma "- поверхностный интеграл II рода" $

$Blue(underline("Определение:"))$ *Оператором Гамильтона (набла)* называется символьный векторный дифференциальный оператор:
$ arrow(nabla) = (partial)/(partial x) arrow(i) + (partial)/(partial y) arrow(j) + (partial)/(partial z) arrow(k) $

С помощью оператора $arrow(nabla)$ основные операции векторного анализа записываются компактно:
- *Дивергенция* (скалярное произведение): $op("div") arrow(a) = (arrow(nabla), arrow(a)) = (partial P)/(partial x) + (partial Q)/(partial y) + (partial R)/(partial z)$.
- *Ротор (вихрь)* (векторное произведение):
  $ op("rot") arrow(a) = [arrow(nabla) times arrow(a)] = mat(delim: "|", arrow(i), arrow(j), arrow(k); (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); P, Q, R) = arrow(b) $

#theorem("Формула Стокса")[
  Циркуляция $arrow(a)$ вдоль замкнутого контура $L$ равна потоку нормальной составляющей ротора этого поля через любую гладкую ориентированную поверхность $sigma$, натянутую на контур $L$
  $ integral.cont_L (arrow(a), d arrow(l)) = iint_sigma (op("rot") arrow(a), arrow(n)_e) d sigma $
]

#Comment(color: rgb("#c0f0d4"))[
  #text(size: 9pt)[
    *Примечание к вычислению.* На практике при сведении поверхностного интеграла к двойному по проекции $D_(x y)$ не обязательно нормировать вектор нормали — его длина сократится при замене элемента площади $d S$. 

    Для поверхности, заданной явно уравнением $z = z(x, y)$, удобно сразу брать неединичный вектор нормали:
    $ arrow(N) = (-z'_x, -z'_y, 1) $

    Его длина равна $abs(arrow(N)) = sqrt(1 + (z'_x)^2 + (z'_y)^2)$, а единичная нормаль выражается как $arrow(n) = arrow(N) / abs(arrow(N))$. 

    При переходе к интегралу по области $D_(x y)$ элемент площади $d S$ расписывается через косинус угла $gamma$:
    $ d S = (d x d y) / abs(cos gamma), quad "где" quad abs(cos gamma) = 1 / sqrt(1 + (z'_x)^2 + (z'_y)^2) = 1 / abs(arrow(N)) $

    Подставляя $arrow(n)$ и $d S$ в интеграл Стокса, видим, что множители $abs(arrow(N))$ взаимно уничтожаются:
    $ iint_S (op("rot") arrow(F), arrow(n)) d S 
      = iint_(D_(x y)) (op("rot") arrow(F), arrow(N) / abs(arrow(N))) dot abs(arrow(N)) d x d y 
      = iint_(D_(x y)) (op("rot") arrow(F), arrow(N)) d x d y $
  ]
]

#align(center)[
  #table(
    columns: (auto, auto), 
    align: horizon, 
    inset: (x: 10pt, y: 5pt), 
    stroke: 0.6pt,

    [*Ньютона–Лейбница*], [$integral_a^b f(x) d x = F(x) |_a^b$, где $F'(x) = f(x)$],
    [*Грина*], [$integral.cont_L P d x + Q d y = iint_(D_(x y)) ((partial Q)/(partial x) - (partial P)/(partial y)) d x d y$],
    [*Стокса*], [$integral.cont_L P d x + Q d y + R d z = iint_sigma (arrow(n)_e, op("rot") arrow(a)) d sigma$],
    [*Остроградского–Гаусса*], [$oiint_sigma (arrow(a), arrow(n)_e) d sigma = iiint_V op("div") arrow(a) d V$],
  )
  Во всех этих формулах левая и правая часть связаны через производные ( или по-взрослому _дифференциальные операторы_)
]


*Общая формула Стокса*

Стокс сформулировал обобщение для всех формул выше:
$ integral_(partial M) omega = integral_M d omega $
где:
- $M$ — гладкое ориентированное многообразие размерности $n$, а $partial M$ — его граница (размерности $n - 1$);
- $omega$ — дифференциальная форма $(n - 1)$-й степени;
- $d omega$ — внешний дифференциал формы $omega$ (дифференциальная форма $n$-й степени).

#Comment(color: rgb("#e8d0e6"))[
  *Что значат все эти слова?*
  - *Топологическое многообразие* — это пространство: $forall p$ — точки $exists$ окрестность $U(p)$, такая что $exists phi: U -> RR^n$, где $phi$ — биекция, $phi$ и $phi^(-1)$ непрерывны, а $phi(U)$ — открытое подмножество $RR^n$. $(U, phi)$ — *карта*.
  - *Гладкое многообразие* — это топологическое многообразие, где для любых двух карт $(U_1, phi_1)$ и $(U_2, phi_2)$ с $U_1 inter U_2 eq.not emptyset$ отображение $phi_2 compose phi_1^(-1): phi_1(U_1 inter U_2) -> phi_2(U_1 inter U_2)$ бесконечно дифференцируемо. Набор таких карт — *атлас*.
  - *Ориентированное многообразие* — это гладкое многообразие с согласованным выбором направления (ориентации) в каждой точке, то есть якобиан перехода $det J(phi_2 compose phi_1^(-1)) > 0$ на пересечении любых двух карт.
    #text(size: 9pt)[_(В малой окрестности точки отображение можно приблизить линейным преобразованием с помощью матрицы Якоби (аналог приближения дифференциалом). При переходе определителя якобиана через $0$ два линейно независимых вектора схлопываются в одну прямую и теряется ориентация. Почему это плохо? Это значит, что при разных обходах точки мы можем получить разные значения интеграла и интеграл перестанет иметь смысл.)_]
  - *Граница $partial M$* — это точки многообразия, окрестности которых устроены как полупространство $RR^n_+ = {(x_1, dots, x_n) in RR^n | x_n >= 0}$ с координатой $x_n = 0$. Сама $partial M$ является многообразием размерности $n - 1$.
  - *Дифференциальная форма степени $k$* — это объект, который можно интегрировать по $k$-мерным поверхностям; в каждой точке она сопоставляет набору из $k$ касательных векторов число (кососимметрично и полилинейно), то есть измеряет ориентированный $k$-мерный объём.
  - *Внешний дифференциал $d omega$* — это операция, превращающая $k$-форму в $(k + 1)$-форму и обобщающая градиент, ротор и дивергенцию.
]