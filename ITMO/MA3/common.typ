#import "requirements.typ": *

#let (theorem, definition, remark, proof, example) = frames(
  theorem:   ("Теорема",   navy),     
  definition:("Определение", blue),
  remark:    ("Замечание", teal),
  proof:     ("Доказательство", purple),
  example:   ("Пример", blue),
)

#let Box(body, align: left, inset: 0.8em) = std.align(align)[
  #box(
    stroke: 0.4pt + gray,
    inset: inset,
    radius: 3pt,
  )[
    #set std.align(left)
    #set text(size: 10pt, style: "italic")
    #body
  ]
]

// Fancy block
#let Block(body, ..args) = {
  block(
    body,
    inset: (x: 1em),
    stroke: (left: 3pt + gray),
    outset: (y: 3pt, left: -3pt),
    ..args,
  )
}

#let Comment(body, color: luma(245), ..args) = [
  #block(
    fill: color,
    inset: 10pt,
    radius: 5pt,
    stroke: (cap: "round", dash: "dotted"),
    ..args,
  )[#body]
]

#let sh = math.op("sh")
#let ch = math.op("ch")
#let th = math.op("th")
#let tg = math.op("tg")
#let ctg = math.op("ctg")
#let arctg = math.op("arctg")
#let arcctg = math.op("arcctg")
#let arcsh = math.op("arcsh")
#let arcch = math.op("arcch")
#let arcth = math.op("arcth")
#let Si = math.op("Si")
#let grad = math.op("grad")
#let divop = math.op("div")
#let rot = math.op("rot")

// Integrals shorthands
#let iint = sym.integral.double
#let iiint = sym.integral.triple
#let oint = sym.integral.cont
#let oiint = sym.integral.surf

// Color helpers
#let Green(x) = text(green.darken(20%), x)
#let Red(x) = text(red.darken(20%), x)
#let Blue(x) = text(blue.darken(20%), x)
#let Orange(x) = text(orange.darken(20%), x)
