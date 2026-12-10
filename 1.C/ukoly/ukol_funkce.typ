// Package imports.
#import "@preview/cetz:0.5.3"

// Page setup.
#set page(paper: "a4", margin: 1in)

// Title setup
#show title: set text(font: "Noto Sans")

// Heading setup.
#show heading: set text(font: "Noto Sans")

// Paragraph setup.
#set text(size: 12pt, font: "Noto Serif")
#set par(justify: true)

// Math setup.
#show math.equation: set text(font: "Noto Sans Math")

// Emojis
#import emoji: amphora, basecap, glasses

#align(center)[
  #rect(
    inset: 12pt,
    fill: teal.transparentize(80%),
    stroke: teal.transparentize(50%) + 1pt,
    [#title[Dobrovolný úkol -- 1.C MAT]],
  )
]
#v(12pt)

V tomto úkolu si trochu zapřemýšlíte o vlastnostech funkcí.

#enum[
  Funkce $f: a -> b$ je _prostá_, když každé dva různé prvky z $a$ pošle na dva
  různé prvky z $b$, formálně
  #math.equation(numbering: none, block: true)[
    $(forall x_1, x_2 in a)((x_1 != x_2) => (f(x_1) != f(x_2))$.
  ]
  Když #text(fill: red)[$a = {amphora, basecap, glasses}$] a #text(fill: blue)[$b = {at, compose.o, diamond.stroked, infinity.tie}$], vyberte obrázky
  všech funkcí #box[$f: #text(fill: red)[$a$] -> #text(fill: blue)[$b$]$], které
  jsou _prosté_.
  #v(12pt)
  #cetz.canvas({
    import cetz.draw: *

    content((0, 3), name: "amphora", [#amphora])
    content((0, 2), name: "basecap", [#basecap])
    content((0, 1), name: "glasses", [#glasses])

    content((2, 3), name: "at", text(fill: blue)[$at$])
    content((2, 2), name: "compose", text(fill: blue)[$compose.o$])
    content((2, 1), name: "diamond", text(fill: blue)[$diamond.stroked$])
    content((2, 0), name: "infinity", text(fill: blue)[$infinity.tie$])

    line("amphora", "diamond", mark: (end: "stealth"))
    line("basecap", "compose", mark: (end: "stealth"))
    line("glasses", "at", mark: (end: "stealth"))
  })
]
