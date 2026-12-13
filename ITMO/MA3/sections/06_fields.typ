#import "../requirements.typ": *
#import "../common.typ": *

= Поля

== Скалярное поле

В каждой точке пространства задана скалярная функция $u = u(x, y, z)$ или на плоскости $u = u(x, y)$ (примеры: температура, потенциал, высота).

1. *Линии и поверхности уровня:*
  - В пространстве ($RR^3$): $u(x, y, z) = "const"$ — поверхности уровня;
  - На плоскости ($RR^2$): $u(x, y) = "const"$ — линии уровня.

2. *Градиент:*
  $ "grad" u = (partial u)/(partial x) arrow(i) + (partial u)/(partial y) arrow(j) + (partial u)/(partial z) arrow(k) = nabla u $
  где $nabla$ — оператор «набла» (оператор Гамильтона). Градиент указывает направление и величину максимальной скорости изменения функции.

3. *Производная по направлению заданного вектора $arrow(l) = (l_x; l_y; l_z)$:*

#grid(
  columns: (auto, 1fr),
  gutter: 1em,
  align: horizon,

  figure(
    canvas(length: 0.75cm, {
      import draw: *

      // Направляющий вектор l
      line((0, 0), (4.2, 0), mark: (end: ">", fill: black), stroke: 1.2pt)
      content((4.45, 0), $arrow(l)$)

      // Вектор градиента grad u
      line((0, 0), (2.6, 1.8), mark: (end: ">", fill: blue), stroke: 1.5pt + blue)
      content((2.6, 2.15), text(fill: blue)[$arrow("grad") u$])

      // Проекция (производная по направлению)
      line((0, 0), (2.6, 0), mark: (end: ">", fill: red), stroke: 1.6pt + red)
      content((1.3, -0.45), text(fill: red)[$(partial u)/(partial l)$])

      // Перпендикуляр, опускающийся на вектор l
      line((2.6, 1.8), (2.6, 0), stroke: (paint: gray, dash: "dashed"))

      // Дуга угла phi
      arc((0.9, 0), start: 0deg, stop: 34.7deg, radius: 0.9, stroke: 0.9pt)
      content((1.25, 0.35), $phi$)
    }),
  ),

  [
    Производная по направлению $arrow(l)$ численно равна проекции градиента на это направление:
    $ (partial u)/(partial l) = |"grad" u| dot cos phi = (("grad" u, arrow(l)))/(|arrow(l)|) $
  ],
)

== Векторное поле

В каждой точке пространства задан вектор $arrow(a) = (P; Q; R) = P arrow(i) + Q arrow(j) + R arrow(k)$.

+ *Векторные (силовые) линии* — линии, в каждой точке которых касательная совпадает с направлением вектора $arrow(a)$ (то есть $arrow(a) parallel d arrow(r)$).
  - Уравнение векторных линий (условие коллинеарности $arrow(a)$ и $d arrow(r) = (d x; d y; d z)$) задаётся системой дифференциальных уравнений:
    $ (d x)/P = (d y)/Q = (d z)/R $

+ *Линейный интеграл* — криволинейный интеграл II рода по участку кривой $L$ _(физический смысл: работа векторного поля на участке траектории)_:
  $ integral_L (arrow(a), d arrow(r)) = integral_L P d x + Q d y + R d z $

+ *Циркуляция вектора* — криволинейный интеграл II рода по замкнутому контуру $L$ _(работа поля на замкнутом участке)_:
  $ Gamma = oint_L (arrow(a), d arrow(r)) = oint_L P d x + Q d y + R d z $

+ *Поток векторного поля:*
  - *Через незамкнутую поверхность $sigma$:*
    $ Pi = iint_sigma (arrow(a), arrow(n)_0) d sigma = iint_(D_(x y)) ((arrow(a), arrow("grad") F))/F'_z d x d y $
  - *Через замкнутую поверхность $sigma$ (формула Остроградского — Гаусса):*
    $ Pi = oiint_sigma (arrow(a), arrow(n)_0) d sigma = iiint_V "div" arrow(a) d V $

=== Потенциальное векторное поле

Пусть вектор $arrow(a) = P arrow(i) + Q arrow(j) + R arrow(k)$ создаёт векторное поле.
- Если $arrow(a) = "grad" u$ для некоторой скалярной функции $u$, то поле называется *потенциальным*, а $u(x, y, z)$ — *скалярным потенциалом*.
- Условие потенциальности (в односвязной области): $"rot" arrow(a) = arrow(0)$ (ротор поля равен нулю, поле — *безвихревое*).

По формуле Стокса:
$ oint_L (arrow(a), arrow(tau)_0) d l = iint_sigma ("rot" arrow(a), arrow(n)_0) d sigma $

Так как $"rot" arrow(a) = arrow(0)$, циркуляция по любому замкнутому контуру равна нулю ($Gamma = 0$), следовательно, линейный интеграл не зависит от пути интегрирования.

*Нахождение скалярного потенциала:*
Выбираем произвольную фиксированную точку $M_0(x_0; y_0; z_0)$ и текущую точку $M(x; y; z)$:
$ u(x, y, z) = integral_(x_0)^x P(x; y_0; z_0) d x + integral_(y_0)^y Q(x; y; z_0) d y + integral_(z_0)^z R(x; y; z) d z + C $

=== Соленоидальное векторное поле

+ *Условие соленоидальности:* $"div" arrow(a) = 0$.
  Дивергенция определяется как предел отношения потока через замкнутую поверхность к объёму при стягивании поверхности в точку:
  $ "div" arrow(a) = lim_(V -> 0) (oiint_sigma (arrow(a), arrow(n)^0) d sigma)/V $
  - Если $"div" arrow(a) > 0$ — в точке находится *источник* векторных линий;
  - Если $"div" arrow(a) < 0$ — в точке находится *сток* векторных линий;
  - Если $"div" arrow(a) = 0$ — векторные линии замкнуты (не начинаются и не обрываются в области; пример — магнитное поле постоянного магнита).

+ *Векторный потенциал:* вектор $arrow(a)$, создающий соленоидальное поле, является ротором некоторого вектора $arrow(b)$:
  $ arrow(a) = "rot" arrow(b) "где" arrow(b) "называется векторным потенциалом" $

  #Comment[
    Для односвзяных областей условие соленоидальности $"div" arrow(a) = 0$ эквивалентно существованию векторного потенциала $arrow(b)$, такого что $arrow(a) = "rot" arrow(b)$.
  ]

+ *Поток через замкнутую поверхность:*
  $ oiint_sigma (arrow(a), arrow(n)^0) d sigma = 0 $

+ *Векторная трубка* — поверхность, образованная векторными линиями, проходящими через каждую точку некоторого замкнутого контура $L$:
  - У соленоидального поля все векторные линии лежат либо полностью внутри трубки, либо полностью снаружи (не пересекают её боковую поверхность);
  - Поток векторного поля через любое поперечное сечение векторной трубки постоянен.

*Вычисление векторного потенциала:*
+ Векторный потенциал $arrow(B)$ поля $arrow(A)$ ($arrow(A) = rot arrow(B)$) определяется *с точностью до $grad phi(x, y, z)$*, где $phi(x, y, z)$ — произвольная скалярная функция:
   если $arrow(B)$ — векторный потенциал, то $arrow(B) + arrow(grad) phi$ также является векторным потенциалом, так как
   $ rot (arrow(B) + arrow(grad) phi) = rot arrow(B) + rot arrow(grad) phi = rot arrow(B), quad "так как" quad rot arrow(grad) phi = arrow(nabla) times arrow(nabla) phi = arrow(0) "(обоснование в следующем разделе)" $

+ Распишем $arrow(A) = rot arrow(B)$ по определению ротора:
   $ arrow(A) = rot arrow(B) = mat(delim: "|", arrow(i), arrow(j), arrow(k); (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); B_x, B_y, B_z) = arrow(i)((partial B_z)/(partial y) - (partial B_y)/(partial z)) + arrow(j)((partial B_x)/(partial z) - (partial B_z)/(partial x)) + arrow(k)((partial B_y)/(partial x) - (partial B_x)/(partial y)). $

   Получаем систему уравнений:
   $ cases(
     (partial B_z)/(partial y) - (partial B_y)/(partial z) = A_x,
     (partial B_x)/(partial z) - (partial B_z)/(partial x) = A_y,
     (partial B_y)/(partial x) - (partial B_x)/(partial y) = A_z
   ) $

   Пользуясь свободой выбора с точностью до $grad phi$, одну из компонент потенциала можно положить равной нулю, например $B_z = 0$:
   $ cases(
     -(partial B_y)/(partial z) = A_x &==> B_y = -integral_(z_0)^z A_x d z,
     (partial B_x)/(partial z) = A_y &==> B_x = integral_(z_0)^z A_y d z,
     (partial B_y)/(partial x) - (partial B_x)/(partial y) = A_z
   ) $

#underline("Пример:") Найти векторный потенциал поля $arrow(A) = 2y arrow(i) - z arrow(j) + 2x arrow(k)$.

$ divop arrow(A) = 0 + 0 + 0 = 0 ==> exists "векторный потенциал" arrow(B). $
Положим $B_z = 0$:
$ cases(
  -(partial B_y)/(partial z) = 2y,
  (partial B_x)/(partial z) = -z,
  (partial B_y)/(partial x) - (partial B_x)/(partial y) = 2x
) ==> cases(
  B_y = -integral 2y d z = -2y z + f(x, y),
  B_x = integral (-z) d z = -z^2/2 + g(x, y)
) $
Подставим в третье уравнение:
$ (partial)/(partial x)(-2y z + f(x, y)) - (partial)/(partial y)(-z^2/2 + g(x, y)) = 2x ==> (partial f)/(partial x) - (partial g)/(partial y) = 2x. $
Пусть $g(x, y) = 0$, тогда $(partial f)/(partial x) = 2x ==> f(x, y) = integral 2x d x = x^2 + phi(y)$. Итого:
$ arrow(B) = -z^2/2 arrow(i) + (x^2 - 2y z + phi(y)) arrow(j) + grad u. $

== Дифференциальные операторы 2-го порядка

=== Скалярное поле $u = u(x, y, z)$

Для скалярного поля $u$ определён оператор 1-го порядка — вектор градиента:
$ arrow(nabla) u = grad u = (partial u)/(partial x) arrow(i) + (partial u)/(partial y) arrow(j) + (partial u)/(partial z) arrow(k). $

Возможные повторные дифференциальные операции:
+ *$grad grad u$* — не реализуемо, так как градиент применяется только к скалярной функции, а $grad u$ является вектором.

+ *$divop grad u$* — *скалярный лапласиан*:
  $ divop grad u = (arrow(nabla), arrow(nabla) u) = (arrow(nabla), arrow(nabla)) u = arrow(nabla)^2 u = (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) + (partial^2 u)/(partial z^2) = Delta u, $
  где $arrow(nabla)^2 = Delta$ — *оператор Лапласа* (скалярный лапласиан).

+ *$rot grad u$* — тождественно равен нулевому вектору:
  $ rot grad u = arrow(nabla) times arrow(nabla) u = arrow(0). $

  #Comment(color: rgb("#c0f0d4"), breakable: false)[
    #text(size: 9.5pt)[
      - *Интуиция:* $grad u$ всегда указывает направление наискорейшего подъёма «в гору», а $rot$ измеряет закрученность (вихрь) поля. Нельзя всё время идти вверх по склону и вернуться в исходную точку по замкнутому контуру — в градиентном поле нет вихря.
      - *По теореме Шварца:* подставляя компоненты $grad u$ в формулу ротора, получаем
        $ rot(grad u) = mat(delim: "|", arrow(i), arrow(j), arrow(k); (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); (partial u)/(partial x), (partial u)/(partial y), (partial u)/(partial z)) = arrow(i) lr(((partial^2 u)/(partial y partial z) - (partial^2 u)/(partial z partial y))) + arrow(j) lr(((partial^2 u)/(partial z partial x) - (partial^2 u)/(partial x partial z))) + arrow(k) lr(((partial^2 u)/(partial x partial y) - (partial^2 u)/(partial y partial x))) = arrow(0), $
        так как для гладкой функции $u$ смешанные производные не зависят от порядка дифференцирования ($(partial^2 u)/(partial y partial z) = (partial^2 u)/(partial z partial y)$ и т.д.).
    ]
  ]

#Block[
  Если получено, например, $Delta u = 4x + 2y - 3z$, то источники и стоки в пространстве распределены неравномерно. Плоскость $4x + 2y - 3z = 0$ делит пространство поля на две части:
  - $4x + 2y - 3z > 0$ ($Delta u > 0$) — зона стоков _(для поля убывания потенциала $-grad u$; для $arrow(a) = grad u$ здесь $divop arrow(a) > 0$)_;
  - $4x + 2y - 3z < 0$ ($Delta u < 0$) — зона истоков _(для $-grad u$; для $arrow(a) = grad u$ здесь $divop arrow(a) < 0$)_.
]

#Box[
  Если $Delta u = 0$, то поле называется *гармоническим*. Для градиентного поля $arrow(a) = grad u$ это равносильно одновременному выполнению условий соленоидальности и потенциальности:
  $ Delta u = 0 <==> divop arrow(a) = 0, quad rot arrow(a) = arrow(0) quad (arrow(a) = grad u). $
]

=== Векторное поле $arrow(a)$

Для векторного поля $arrow(a) = (a_x; a_y; a_z)$ определены два оператора 1-го порядка: $divop arrow(a)$ (скаляр) и $rot arrow(a)$ (вектор).

+ *$grad divop arrow(a)$:*
  $ grad divop arrow(a) = arrow(nabla) (arrow(nabla), arrow(a)). $
  При этом *$rot divop arrow(a)$* и *$divop divop arrow(a)$* — не реализуемы, так как $divop arrow(a)$ — скаляр.

+ *$divop rot arrow(a)$:*
  Смешанное произведение в символьной записи даёт определитель с двумя одинаковыми строками:
  $ divop rot arrow(a) = (arrow(nabla), [arrow(nabla) times arrow(a)]) = mat(delim: "|", (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); a_x, a_y, a_z) = 0. $

+ *$rot rot arrow(a) eq.not arrow(0)$ и векторный лапласиан $Delta arrow(a)$:*
  Повторный ротор в общем случае не равен нулю. Через него и градиент дивергенции выражается *векторный лапласиан* $Delta arrow(a)$:
  $ Delta arrow(a) = underbrace(grad(divop arrow(a)), #text(size: 9pt)[продольная составляющая\ поля $arrow(a)$ (растяжение или сжатие)]) - underbrace(rot rot arrow(a), #text(size: 9pt)[поперечная составляющая\ (сдвиг, вращение, вихрь)]), $
  или в символьной записи через оператор Гамильтона:
  $ Delta arrow(a) = arrow(nabla)(arrow(nabla), arrow(a)) - [arrow(nabla), [arrow(nabla), arrow(a)]]. $

  Покомпонентно векторный лапласиан записывается через скалярный лапласиан каждой координаты:
  $ Delta arrow(a) = Delta a_x arrow(i) + Delta a_y arrow(j) + Delta a_z arrow(k), $
  где $Delta a_x = (partial^2 a_x)/(partial x^2) + (partial^2 a_x)/(partial y^2) + (partial^2 a_x)/(partial z^2)$ (и аналогично для $Delta a_y$, $Delta a_z$).

#underline("Пример:") Если $Delta arrow(a) = 6 arrow(k)$, то $Delta a_x = 0$, $Delta a_y = 0$, $Delta a_z = 6$ — вдоль оси $O z$ имеется неоднородность векторного поля; так как $Delta a_z = 6 > 0$, вдоль $O z$ достигается минимум.


