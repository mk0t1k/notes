#import "requirements.typ": *
#import "common.typ": *

#set text(lang: "rus")
#set page(
    paper: "a4",
    margin: (top: 3cm, rest: 0.5cm, bottom: 1cm),
    numbering: "1"
    )

#show heading.where(level: 1): it => [
  #set text(14pt, weight: "bold")
  #it
]

#show heading.where(level: 2): it => [
  #set text(12pt, weight: "bold")
  #it
]

#show math.equation.where(block: true): set align(left)

#show: frame-style(styles.hint)

#align(center)[
    #text(size: 17pt, weight: "bold")[ITMO University] \
    #text(weight: "bold", size: 15pt)[Software Engineering] \
    #v(2em)

    #text(size: 16pt, weight: "bold")[Математический анализ] \
    #v(1em)
    #text(size: 13pt)[Лектор: Гончар Л. И.]
    #v(1em)
    #text(size: 11pt)[2nd Year, Fall Semester] \
    #v(3em)

    #text(size: 14pt)[Написан: Коткин Михаил, M3200]\
    
    #v(40em)
    #text(size: 9pt, fill: rgb("#b7b4b4"))[скомпилировано в #datetime.today().display() c https://github.com/mk0t1k/notes]\
]

#pagebreak()
// Оглавление
#set heading(numbering: "1.")
#outline(title: "Содержание")
#pagebreak()

#include "sections/01_double_integrals.typ"
#include "sections/02_triple_integrals.typ"
#include "sections/03_improper_integrals.typ"
#include "sections/04_line_integrals.typ"
#include "sections/05_surface_integrals.typ"
#include "sections/06_fields.typ"