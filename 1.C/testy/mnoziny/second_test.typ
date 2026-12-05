// Package imports
#import "@preview/cheq:0.2.2": checklist
#import "@preview/cetz:0.5.3"
#import "@preview/cetz-venn:0.2.0": venn3
#import "@preview/oxifmt:0.2.1": strfmt
#import "@preview/icu-datetime:0.2.2" as icu


// Define custom colors
#let crimson = rgb("#B80F0A")
#let airblue = rgb("#00308F")
#let raingreen = rgb("#00755E")
#let ashgray = rgb("#B2BEB5")
#let brown = rgb("#5C4033")
#let jazzberry = rgb("#A50B5E")
#let amber = rgb("#D48A00")

// diagram shorthand
#let venn-box(
  box-label,
  only-e,
  only-a,
  only-d,
  e-and-a,
  e-and-d,
  a-and-d,
  all-three,
) = {
  align(center)[
    // Box is 7.0 x 6.6 units -> ~7.35cm x 6.9cm at length: 1.05cm (fits 2x2 on one page)
    #cetz.canvas(length: 1.05cm, {
      import cetz.draw: *

      // Outer box
      rect((-3.5, -3.5), (3.5, 3.1), stroke: 1pt + black)

      // Box label (A, B, or C) in the top-left corner
      // content(
      //   (-3.25, 2.85),
      //   anchor: "north-west",
      //   text(weight: "bold", size: 13pt)[#box-label],
      // )

      // Three full circles of radius 2, spaced well apart
      circle((-1.0, 0.58), radius: 2, stroke: 1.5pt + crimson) // a
      circle((1.0, 0.58), radius: 2, stroke: 1.5pt + airblue) // b
      circle((0, -1.15), radius: 2, stroke: 1.5pt + raingreen) // c

      // Set labels just outside each circle
      content((-2.75, 2.25), text(fill: crimson, weight: "bold")[a])
      content((2.75, 2.25), text(fill: airblue, weight: "bold")[b])
      content((-2.15, -2.85), text(fill: raingreen, weight: "bold")[c])

      // Region numbers placed at the exact geometric centers of the 7 regions
      set-style(content: (padding: 0pt))
      content((-1.73, 1.0), text(size: 9pt)[#only-e])
      content((1.73, 1.0), text(size: 9pt)[#only-a])
      content((0, -2.0), text(size: 9pt)[#only-d])
      content((0, 1.35), text(size: 9pt)[#e-and-a])
      content((-1.17, -0.68), text(size: 9pt)[#e-and-d])
      content((1.17, -0.68), text(size: 9pt)[#a-and-d])
      content((0, 0), text(size: 9pt)[#all-three])
    })
  ]
}

// Set page and fonts
#let page-counter(cur, last) = {
  strfmt("Strana {} ze {}", cur, last)
}

// Set list properties
#set list(indent: 12pt)

#set text(lang: "cs")
#set page(
  paper: "a4",
  margin: (x: 1in, y: 1in),
  header: context {
    let current-page = counter(page).get().first()
    set text(size: 12pt, font: "TeX Gyre Schola")
    if current-page > 1 [
      Test B
      #h(1fr)
      #counter(page).display(
        page-counter,
        both: true,
      )
      #h(1fr)
      #icu.fmt(datetime.today(), locale: "cs", length: "long")
      #v(-8pt)
      #line(length: 100%, stroke: .5pt + ashgray)
    ]
  },
)
#show heading.where(
  level: 1,
): it => block(width: 100%)[
  #set text(font: "TeX Gyre Adventor", 14pt)
  #it.body
]
#show math.equation: set text(
  font: "TeX Gyre Schola Math",
  size: 12pt,
)
#show raw: set text(
  font: "TeX Gyre Cursor",
  size: 12pt,
)
#set par(
  justify: true,
)

// Points function
#let points(number) = {
  place(
    top + right,
    dx: 1in - 18pt,
  )[#text(airblue)[[#number %]]]
}

#let boxik() = box(width: 1.2em, height: 1.2em, fill: luma(220), baseline: 20%)

// Color functions.
#let clr(body) = text(fill: crimson)[#body]
#let clb(body) = text(fill: airblue)[#body]
#let clg(body) = text(fill: raingreen)[#body]
#let clbr(body) = text(fill: brown)[#body]
#let clm(body) = text(fill: jazzberry)[#body]
#let clo(body) = text(fill: amber)[#body]
#let cla(body) = text(fill: ashgray)[#body]

// Blank box
#let blank(width: 12pt) = {
  box(
    fill: ashgray.transparentize(50%),
    width: width,
    height: 12pt,
    baseline: 3pt,
  )
}

// Title
#set text(
  font: "TeX Gyre Adventor",
  size: 24pt,
)
#align(center)[
  Množinové operace
]
#v(-12pt)
#align(center)[
  #text(size: 18pt)[1.C Matematika -- Test B]
]
#set text(
  font: "TeX Gyre Schola",
  size: 12pt,
)

// Warning
#align(center)[
  #box(
    stroke: 1pt + airblue.transparentize(60%),
    radius: 10%,
    width: 80%,
    inset: 12pt,
    fill: airblue.transparentize(90%),
  )[
    Není-li uvedeno jinak, #text(crimson)[*vždy*] (alespoň stručně) objasněte
    svůj myšlenkový pochod. I v uzavřených otázkách.\
    Hodnotí se především systematický přístup k řešení.\
    Při řešení #text(airblue)[*smíte*] používat své poznámky i online materiály.
    Umělou inteligenci používat #text(crimson)[*nesmíte*].
  ]
]
#v(12pt)

Pro účely prvních dvou úloh definujeme následující množiny
#list[
  $#clr[$a$] = {x, y, z, w}$,
][
  $#clb[$b$] = {y, z, k, l}$,
][
  $#clg[$c$] = {x, w, l}$.
][
  $#clm[$d$] = {x, z, k}$
]
#block(width: 100%)[
  #points(25)
  Rozhodněte o platnosti každého z následujících výroků. Svá rozhodnutí
  *komentujte*.

  #list[
    $#clr[$a$] without #clb[$b$] subset.eq #clg[$c$]$,
  ][
    $#clg[$c$] inter #clm[$d$] = #clm[$d$] without (#clr[$a$] union
      #clb[$b$])$,
  ][
    $#clg[$c$] union #clm[$d$] subset.eq (#clr[$a$] union #clb[$b$]) without {y,
      n, m}$.
  ]
]
#pagebreak()

#block(width: 100%)[
  #points(25)
  Z následujících diagramů vyberte ten, který správně representuje množiny
  #clr[$a$], #clb[$b$] a $#clg[$c$]$. Dále do vybraného diagramu zvýrazněte
  množinu $(#clr[$a$] union #clb[$b$] union #clg[$c$]) without (#clr[$a$]
    without (#clb[$b$] inter #clg[$c$]))$.
  #v(1cm)
  // 2-column grid so A, B, and C fit comfortably on a single page
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12pt,
    row-gutter: 24pt,

    venn-box(
      "A",
      [$w$],
      [$k$],
      [$l$],
      [$y$, $z$],
      [$x$],
      [],
      [],
    ),

    venn-box(
      "B",
      [],
      [$k$],
      [],
      [$y$, $z$],
      [$x$, $w$],
      [$l$],
      [],
    ),

    venn-box(
      "C",
      [$x$],
      [$k, l$],
      [],
      [$z$],
      [$w$],
      [],
      [$y$],
    ),
  )
]

#pagebreak()

#block(width: 100%)[
  #points(25)
  Zakreslete do diagramu níže množinu danou pomocí axiomu vydělení zápisem
  #math.equation(numbering: none, block: true)[
    ${x in #clr[$a$] union #clb[$b$] | (x in #clg[$c$]) <=> (x in #clr[$a$] or x
        in.not #clb[$b$])}$.
  ]

  #v(1cm)
  #venn-box("C", [], [], [], [], [], [], [])
]

#pagebreak()

#block(width: 100%)[
  #points(25)
  Použitím *pouze axiomu dvojice a axiomu sumy* vyrobte z množin
  #math.equation(numbering: none, block: true)[
    $a = {1, 2, 4} #h(1cm) b = {{1, 3}, {5}} #h(1cm) c = {6}$
  ]
  množinu ${1, 2, 3, 4, 5, 6}$. *Podrobně* popište, jak axiomy používáte.
]

#v(1fr)
#block(width: 100%)[
  #points(20)
  === #text(airblue)[Bonusová úloha]
  Je pravda, že $a without (b union c) = (a without b) inter (a without c)$
  platí pro *všechny* množiny $a$, $b$, $c$? Dokažte, nebo najděte protipříklad.
]

