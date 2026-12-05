#import "../requirements.typ": *
#import "../common.typ": *

= Тройной интеграл
== Определение и вычисление

Пусть в замкнутой ограниченной области $V subset RR^3$ задана непрерывная функция $u = u(x, y, z)$.

#grid(
  columns: (auto, 1fr),
  column-gutter: 1em,
  align: horizon,

  figure(
    canvas(length: 1.25cm, {
      import draw: *

      // 1. Функция 3D -> 2D (аксонометрия)
      let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)

      // Центр области V и полуоси
      let (xc, yc, zc) = (1.3, 1.85, 1.65)
      let (rx, ry) = (0.72, 0.90)

      // 2. Оси координат
      let axis-style = (stroke: 0.8pt + black, mark: (end: "stealth", fill: black, size: 0.14))
      line(p(0, 0, 0), p(2.8, 0, 0), ..axis-style)
      content(p(2.9, 0, 0), [$x$], anchor: "north-east")

      line(p(0, 0, 0), p(0, 3.4, 0), ..axis-style)
      content(p(0, 3.5, 0), [$y$], anchor: "west")

      line(p(0, 0, 0), p(0, 0, 3.1), ..axis-style)
      content(p(0, 0, 3.2), [$z$], anchor: "south")

      content(p(-0.12, -0.12, 0.05), [$O$], anchor: "south-east")

      // 3. Тело V (контур)
      let (cx, cy) = p(xc, yc, zc)
      circle(
        (cx, cy),
        radius: (0.98, 0.78),
        stroke: 1.1pt + navy,
        fill: navy.lighten(90%).transparentize(25%),
      )

      // Функция точек на линии пересечения поверхностей
      let seam-pt(a) = {
        let x = xc + rx * calc.cos(a)
        let y = yc + ry * calc.sin(a)
        let z = zc + 0.08 * calc.sin(2 * a)
        p(x, y, z)
      }

      // 4. Линия пересечения поверхностей (углы подобраны строго под левый и правый края в аксонометрии):
      // Дальняя (невидимая) дуга: от 130° до 310°
      line(
        ..range(13, 32).map(k => seam-pt(k * 10deg)),
        stroke: (paint: green.darken(25%), thickness: 0.85pt, dash: "dashed"),
      )
      // Ближняя (видимая) дуга: от -50° до 130°
      line(
        ..range(-5, 14).map(k => seam-pt(k * 10deg)),
        stroke: (paint: green.darken(25%), thickness: 1pt),
      )

      // Выноска точно от левого края линии пересечения
      let seam-anchor = seam-pt(-50deg)
      line(seam-anchor, (cx - 1.15, cy - 0.15), stroke: 0.5pt + green.darken(30%))
      content(
        (cx - 1.18, cy - 0.15),
        text(size: 7.5pt, fill: green.darken(35%))[Линия пересечения \ поверхностей],
        anchor: "east",
      )

      // 5. Подписи верхней и нижней поверхностей
      line((cx + 0.25, cy + 0.75), (cx + 0.50, cy + 1.02), stroke: 0.5pt + navy)
      content((cx + 0.53, cy + 1.04), [$z = z_2(x, y)$], anchor: "west")

      // Опущенная выноска для z_1(x, y), не перекрывающая контур
      line((cx - 0.10, cy - 0.77), (cx - 0.22, cy - 1.15), stroke: 0.5pt + navy)
      content((cx - 0.22, cy - 1.18), [$z = z_1(x, y)$], anchor: "north")

      // 6. Компактный элементарный параллелепипед Delta V_i
      let (x1, x2) = (1.22, 1.38)
      let (y1, y2) = (1.76, 1.94)
      let (z1, z2) = (1.57, 1.73)

      line(p(x1, y1, z1), p(x2, y1, z1), stroke: (paint: blue.darken(20%), thickness: 0.45pt, dash: "dashed"))
      line(p(x1, y1, z1), p(x1, y2, z1), stroke: (paint: blue.darken(20%), thickness: 0.45pt, dash: "dashed"))
      line(p(x1, y1, z1), p(x1, y1, z2), stroke: (paint: blue.darken(20%), thickness: 0.45pt, dash: "dashed"))

      line(
        p(x2, y1, z1), p(x2, y2, z1), p(x2, y2, z2), p(x2, y1, z2),
        close: true, stroke: 0.55pt + blue.darken(20%), fill: blue.lighten(75%).transparentize(35%),
      )
      line(
        p(x1, y2, z1), p(x2, y2, z1), p(x2, y2, z2), p(x1, y2, z2),
        close: true, stroke: 0.55pt + blue.darken(20%), fill: blue.lighten(65%).transparentize(35%),
      )
      line(
        p(x1, y1, z2), p(x2, y1, z2), p(x2, y2, z2), p(x1, y2, z2),
        close: true, stroke: 0.55pt + blue.darken(20%), fill: blue.lighten(55%).transparentize(25%),
      )

      let (xi, yi, zi) = ((x1 + x2) / 2, (y1 + y2) / 2, (z1 + z2) / 2)
      circle(p(xi, yi, zi), radius: 0.022, fill: red.darken(10%), stroke: none)
    })
  ),
  [
    Разобьём область $V$ на $n$ элементарных областей с объёмами $Delta V_i = Delta x_i dot Delta y_i dot Delta z_i$ ($i = 1, dots, n$). Внутри каждой области выберем произвольную точку $P_i (x_i, y_i, z_i)$ и составим интегральную сумму:

    $ sigma = sum_(i=1)^n u(x_i, y_i, z_i) Delta V_i = sum_(i=1)^n u(x_i, y_i, z_i) Delta x_i Delta y_i Delta z_i $
    #align(right, text(size: 8.5pt)[_— #Blue("интегральная сумма Римана")_])

    $ lim_(n -> infinity) sum_(i=1)^n u(x_i, y_i, z_i) Delta x_i Delta y_i Delta z_i = iiint_V u(x, y, z) d x d y d z $
    #align(right, text(size: 8.5pt)[_— #Blue("тройной интеграл")_])
  ]
)

#Block[
  *Свойства тройного интеграла:* полностью аналогичны свойствам двойного интеграла (линейность, аддитивность по области, интегрирование неравенств, теорема о среднем).
  В частности, объем пространственного тела $V$ равен:
  $ V = iiint_V d x d y d z $
]

*Вычисление тройного интеграла*

#Block[Будем считать через сведение к повтороному трёхкратному интегралу]

Рассмотрим тело ограниченное поверхностями $z = z_1(x, y)$ и $z = z_2(x, y)$. В каждой точке этого тела $u = f(x, y, z)$

$ iiint_V f(x, y, z) d x d y d z = iint_D d x d y integral_(z = z_1(x, y))^(z = z_2(x, y)) f(x, y, z) d z = integral_a^b d x integral_(y_1(x))^(y_2(x)) d y integral_(z_1(x, y))^(z_2(x, y)) f(x, y, z) d z $

Чтобы определить пределы интегрирования, нужно найти линию пересечения поверхностей $z = z_1(x, y)$ и $z = z_2(x, y)$ (приравняв $z_1(x, y) = z_2(x, y)$). Проекция этой кривой на координатную плоскость $O x y$ ограничивает область $D$, по которой затем расставляются пределы по $x$ и $y$.

== Криволинейные координаты в пространстве

*Сферическая система координат*

Положение точки $M(x, y, z)$ в пространстве задается тройкой чисел $(rho, phi, theta)$:
- $rho$ — длина радиус-вектора точки ($rho >= 0$);
- $phi$ — долгота (полярный угол проекции точки на плоскость $O X Y$, $phi in [0, 2pi)$);
- $theta$ — зенитный угол (угол между радиус-вектором и положительным направлением оси $O Z$, $theta in [0, pi]$).

#grid(
  columns: (0.9fr, 1.1fr),
  align: (center + horizon, left + horizon),
  column-gutter: 0.6em,

  [
#canvas(length: 1.1cm, {
  import draw: *
  // Оси
  line((0, 0), (2.4, 0), stroke: 0.8pt, mark: (end: "stealth", fill: black))
  content((2.5, 0), [$y$], anchor: "west")
  line((0, 0), (0, 2.4), stroke: 0.8pt, mark: (end: "stealth", fill: black))
  content((0, 2.5), [$z$], anchor: "south")
  line((0, 0), (-1.2, -0.9), stroke: 0.8pt, mark: (end: "stealth", fill: black))
  content((-1.3, -1.0), [$x$], anchor: "north-east")

  // Вектор OM
  line((0, 0), (1.4, 1.8), stroke: 1.2pt + blue, mark: (end: "stealth", fill: blue))
  content((1.4, 1.8), [$M(x, y, z)$], anchor: "south-west")
  content((0.8, 1.15), text(fill: blue)[$rho$], anchor: "south-east")

  // Проекция на плоскость OXY
  line((1.4, 1.8), (1.4, -0.4), stroke: (paint: gray, dash: "dashed"))
  line((0, 0), (1.4, -0.4), stroke: (paint: gray, dash: "dashed"))

  // Углы theta и phi
  arc((0, 0.8), start: 90deg, stop: 52deg, radius: 0.8, stroke: 0.8pt + red)
  content((0.25, 0.95), text(fill: red)[$theta$], anchor: "south-west")
  arc((-0.4, -0.3), start: -140deg, stop: -15deg, radius: 0.5, stroke: 0.8pt + green.darken(20%))
  content((0.4, -0.3), text(fill: green.darken(20%))[$phi$], anchor: "north")
})
  ],
  [
    #set text(size: 10pt)
    *Формулы перехода от сферических к декартовым координатам:*
    $ cases(
      x = rho cos phi sin theta,
      y = rho sin phi sin theta,
      z = rho cos theta
    ) $
    *Координатные поверхности:*
    - $rho = "const"$ — сфера $x^2 + y^2 + z^2 = R^2$;
    - $theta = "const"$ — круговой конус с вершиной в $O$;
    - $phi = "const"$ — полуплоскость, опирающаяся на ось $O Z$.
  ]
)

Вычислим якобиан перехода к сферическим координатам:
$ J = mat(delim: "|",
  (partial x)/(partial rho), (partial x)/(partial phi), (partial x)/(partial theta);
  (partial y)/(partial rho), (partial y)/(partial phi), (partial y)/(partial theta);
  (partial z)/(partial rho), (partial z)/(partial phi), (partial z)/(partial theta)
) = mat(delim: "|",
  cos phi sin theta, -rho sin phi sin theta, rho cos phi cos theta;
  sin phi sin theta, rho cos phi sin theta, rho sin phi cos theta;
  cos theta, 0, -rho sin theta
) = -rho^2 sin theta 
quad theta in [0, pi], sin theta >= 0 "тогда" |J| = rho^2 sin theta
$

Тогда элемент объема равен $d V = rho^2 sin theta d rho d phi d theta$, а тройной интеграл принимает вид:
$ iiint_V f(x, y, z) d x d y d z = iiint_(V') f(rho cos phi sin theta, rho sin phi sin theta, rho cos theta) rho^2 sin theta d rho d phi d theta $

*Цилиндрическая система координат*

Положение точки $M(x, y, z)$ задается тройкой $(rho, phi, z)$

#grid(
  columns: 2,
  align: (center + horizon, left + horizon),
  column-gutter: 1em,

  [
  $ cases(
    x = rho cos phi,
    y = rho sin phi,
    z = z
  ), quad rho >= 0, quad phi in [0, 2pi) $
  ],
  [
    $ quad J = mat(delim: "|",
      cos phi, -rho sin phi, 0;
      sin phi, rho cos phi, 0;
      0, 0, 1
    ) = rho (cos^2 phi + sin^2 phi) = rho $
  ]
)

Модуль якобиана $|J| = rho$. Элемент объема: $d V = rho d rho d phi d z$. Формула перехода:
$ iiint_V f(x, y, z) d x d y d z = iiint_(V') f(rho cos phi, rho sin phi, z) rho d rho d phi d z $
