// Package imports
#import "@preview/cheq:0.2.2": checklist
#import "@preview/cetz:0.5.3"
#import "@preview/cetz-venn:0.2.0": venn2, venn3
#import "@preview/oxifmt:0.2.1": strfmt
#import "@preview/icu-datetime:0.2.2" as icu

// Define custom colors
#let crimson = rgb("#B80F0A")
#let airblue = rgb("#00308F")
#let raingreen = rgb("#00755E")
#let ashgray = rgb("#B2BEB5")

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
      Mock test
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

// Blank box
#let blank(width: 12pt) = {
  box(
    fill: ashgray.transparentize(50%),
    width: width,
    height: 12pt,
    baseline: 3pt,
  )
}

// Venn diagram helpers
#let shade = luma(200)

// Two-set Venn with a chosen region shaded and a/b labels.
#let venn2-opt(a-fill: none, b-fill: none, ab-fill: none) = align(center)[
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    venn2(
      a-fill: a-fill,
      b-fill: b-fill,
      ab-fill: ab-fill,
      stroke: 1pt + black,
    )
    content((-0.625, 1.5), text(size: 10pt)[a])
    content((0.625, 1.5), text(size: 10pt)[b])
  })
]

// Empty three-set Venn for the student to shade, labelled a/b/c.
#let venn3-empty() = align(center)[
  #cetz.canvas(length: 1.2cm, {
    import cetz.draw: *
    venn3(stroke: 1pt + black)
    content((-1.2, 1.6), text(size: 11pt)[a])
    content((1.2, 1.6), text(size: 11pt)[b])
    content((0, -2.2), text(size: 11pt)[c])
  })
]

// Title
#set text(
  font: "TeX Gyre Adventor",
  size: 24pt,
)
#align(center)[
  Logika a množinové operace
]
#v(-12pt)
#align(center)[
  #text(size: 18pt)[1.C Matematika -- Mock test]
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
    V tomto testu se *nemusíte* vysvětlovat, pokud není uvedeno jinak. Při
    řešení #text(crimson)[*nesmíte*] používat ani své poznámky ani online
    materiály.
  ]
]
#v(12pt)

// Otázka 1 -- uzavřená
#block(width: 100%)[
  #points(5)
  Která z následujících vět je *výrok*? Vyberte *jednu* odpověď.
  #v(0.3cm)
  #enum(numbering: "a)")[
    "Je dnes hezky?"
  ][
    $x + 5 = 12$
  ][
    "Praha je hlavní město Česka."
  ][
    "Zavři okno!"
  ]
]
#pagebreak()

// Otázka 2 -- uzavřená (více operátorů)
#block(width: 100%)[
  #points(5)
  Nechť $p$ je *pravdivý* výrok a $q$ je *lživý* výrok. Který z následujících
  výroků je *pravdivý*? Vyberte *jednu* odpověď.
  #v(0.3cm)
  #enum(numbering: "a)")[
    $(not p) and (not q)$
  ][
    $p and (not q)$
  ][
    $(p => q) and p$
  ][
    $(p and q) or (not p)$
  ]
]
#pagebreak()

// Otázka 3 -- uzavřená (negace kvantifikovaného výroku)
#block(width: 100%)[
  #points(5)
  Jaká je *negace* výroku "Každý student v třídě má kalkulátor"? Vyberte *jednu*
  odpověď.
  #v(0.3cm)
  #enum(numbering: "a)")[
    "Žádný student v třídě má kalkulátor."
  ][
    "Existuje student v třídě, který nemá kalkulátor."
  ][
    "Každý student v třídě má kalkulátor."
  ][
    "Několik studentů v třídě nemá kalkulátor."
  ]
]
#pagebreak()

// Otázka 4 -- uzavřená (operace s množinami)
#block(width: 100%)[
  #points(5)
  Mějme množiny $a = {1, 2, 3, 4, 5}$ a $b = {4, 5, 6, 7}$. Který z následujících
  výroků je *pravdivý*? Vyberte *jednu* odpověď.
  #v(0.3cm)
  #enum(numbering: "a)")[
    $a inter b = {4, 5}$
  ][
    $a union b = {1, 2, 3}$
  ][
    $a without b = {4, 5}$
  ][
    $b without a = {4, 5}$
  ]
]
#pagebreak()

// Otázka 5 -- uzavřená (Vennův diagram, složitější výraz)
#block(width: 100%)[
  #points(5)
  Který z následujících diagramů správně zakresluje množinu
  $(a union b) without (a inter b)$? Vyberte *jednu* odpověď.
  #v(0.5cm)
  #enum(numbering: "a)")[
    #venn2-opt(ab-fill: shade)
  ][
    #venn2-opt(a-fill: shade, b-fill: shade)
  ][
    #venn2-opt(a-fill: shade, b-fill: shade, ab-fill: shade)
  ][
    #venn2-opt(a-fill: shade)
  ]
]
#pagebreak()

// Otázka 6 -- otevřená (negace implikace)
#block(width: 100%)[
  #points(15)
  Napište *negaci* výroku $(p => q)$ použitím *pouze* operátorů $not$, $and$ a
  $or$. Správnost *ověřete pravdivostní tabulkou*.
]
#pagebreak()

// Otázka 7 -- otevřená (predikátová logika, malá písmena)
#block(width: 100%)[
  #points(15)
  Nechť $p(x)$ znamená "x zvládl test" a $q(x)$ znamená "x se učil na test".
  Formalizujte výrok "Každý, kdo se učil, zvládl test" pomocí kvantifikátorů
  $forall$ a $exists$. Poté zapíšete jeho *negaci* v symbolické podobě a slovy.
]
#pagebreak()

// Otázka 8 -- otevřená (výpočet s množinami)
#block(width: 100%)[
  #points(15)
  Mějme množiny $a = {1, 2, 3, 4}$, $b = {3, 4, 5}$ a $c = {4, 5, 6}$. Spočítejte
  a stručně vysvětlete:
  #list[
    $a inter b$,
  ][
    $a union c$,
  ][
    $(a inter b) without c$,
  ][
    $c without (a inter b)$,
  ]
]
#pagebreak()

// Otázka 9 -- otevřená (Vennův diagram tří množin)
#block(width: 100%)[
  #points(15)
  Zakreslete do diagramu níže množinu $(a union b) inter c$.
  #v(0.5cm)
  #venn3-empty()
]
#pagebreak()

// Otázka 10 -- otevřená (slovní úloha s Vennovým diagramem)
#block(width: 100%)[
  #points(15)
  Ve třídě je 30 studentů. 18 z nich hraje fotbal, 15 hraje basketbal a 6 hraje
  oba sporty. Nakreslete Vennův diagram a určete:
  #list[
    Kolik studentů nehraje žádný z těchto sportů?
  ][
    Kolik studentů hraje přesně jeden sport?
  ]
]
