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
#import emoji: amphora, ballotbox, basecap, cockroach, glasses, screwdriver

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

#enum(spacing: 12pt)[
  Funkce $f: a -> b$ je _prostá_, když každé dva různé prvky z $a$ pošle na dva
  různé prvky z $b$, formálně
  #math.equation(numbering: none, block: true)[
    $(forall x_1, x_2 in a)((x_1 != x_2) => (f(x_1) != f(x_2))$.
  ]
  Když #text(fill: red)[$a = {amphora, basecap, glasses}$] a #text(fill: blue)[$b = {at, compose.o, diamond.stroked, infinity.tie}$], vyberte obrázky
  všech funkcí #box[$f: #text(fill: red)[$a$] -> #text(fill: blue)[$b$]$], které
  jsou _prosté_.
  #v(12pt)
  #grid(
    align: horizon + center,
    columns: (1fr, 1fr, 1fr),

    cetz.canvas({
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
    }),
    cetz.canvas({
      import cetz.draw: *

      content((0, 3), name: "amphora", [#amphora])
      content((0, 2), name: "basecap", [#basecap])
      content((0, 1), name: "glasses", [#glasses])

      content((2, 3), name: "at", text(fill: blue)[$at$])
      content((2, 2), name: "compose", text(fill: blue)[$compose.o$])
      content((2, 1), name: "diamond", text(fill: blue)[$diamond.stroked$])
      content((2, 0), name: "infinity", text(fill: blue)[$infinity.tie$])

      line("basecap", "infinity", mark: (end: "stealth"))
      line("amphora", "infinity", mark: (end: "stealth"))
      line("glasses", "compose", mark: (end: "stealth"))
    }),
    cetz.canvas({
      import cetz.draw: *

      content((0, 3), name: "amphora", [#amphora])
      content((0, 2), name: "basecap", [#basecap])
      content((0, 1), name: "glasses", [#glasses])

      content((2, 3), name: "at", text(fill: blue)[$at$])
      content((2, 2), name: "compose", text(fill: blue)[$compose.o$])
      content((2, 1), name: "diamond", text(fill: blue)[$diamond.stroked$])
      content((2, 0), name: "infinity", text(fill: blue)[$infinity.tie$])

      line("amphora", "at", mark: (end: "stealth"))
      line("glasses", "diamond", mark: (end: "stealth"))
    }),
  )
  #v(12pt)
][
  K funkci $f: a -> b$ definujeme funkci *inversní* $f^(-1): b -> a$, která je
  vlastně "$f$ pozpátku", tedy, když $f(x) = y$, pak $f^(-1)(y) = x$. Ovšem,
  inversní funkce nemusí vždycky existovat. Ke všem nakresleným funkcím výše
  nakreslete jejich funkce inversní, pokud existují.
  #v(12pt)
  #grid(
    align: horizon + center,
    columns: (1fr, 1fr, 1fr),

    cetz.canvas({
      import cetz.draw: *

      content((2, 3), name: "amphora", [#amphora])
      content((2, 2), name: "basecap", [#basecap])
      content((2, 1), name: "glasses", [#glasses])

      content((0, 3), name: "at", text(fill: blue)[$at$])
      content((0, 2), name: "compose", text(fill: blue)[$compose.o$])
      content((0, 1), name: "diamond", text(fill: blue)[$diamond.stroked$])
      content((0, 0), name: "infinity", text(fill: blue)[$infinity.tie$])
    }),
    cetz.canvas({
      import cetz.draw: *

      content((2, 3), name: "amphora", [#amphora])
      content((2, 2), name: "basecap", [#basecap])
      content((2, 1), name: "glasses", [#glasses])

      content((0, 3), name: "at", text(fill: blue)[$at$])
      content((0, 2), name: "compose", text(fill: blue)[$compose.o$])
      content((0, 1), name: "diamond", text(fill: blue)[$diamond.stroked$])
      content((0, 0), name: "infinity", text(fill: blue)[$infinity.tie$])
    }),
    cetz.canvas({
      import cetz.draw: *

      content((2, 3), name: "amphora", [#amphora])
      content((2, 2), name: "basecap", [#basecap])
      content((2, 1), name: "glasses", [#glasses])

      content((0, 3), name: "at", text(fill: blue)[$at$])
      content((0, 2), name: "compose", text(fill: blue)[$compose.o$])
      content((0, 1), name: "diamond", text(fill: blue)[$diamond.stroked$])
      content((0, 0), name: "infinity", text(fill: blue)[$infinity.tie$])
    }),
  )
  #v(12pt)
][
  Najděte vlastnost, kterou musí funkce splňovat, aby k ní existovala funkce
  inversní. Úlohy 1 a 2 jsou (snad velmi) užitečným vodítkem. Až na vlastnost
  přijdete, nezapomeňte svůj nález *důkladně* argumentovat. Konkrétně, chci,
  abyste argumentovali, že když má funkce danou vlastnost, tak pak k ní existuje
  funkce inversní a naopak, když k funkci existuje funkce inversní, tak musí mít
  danou vlastnost (to je logická ekvivalence).
][
  Říkáme, že funkce $f: a -> b$ je _na_ množinu $b$, když úplně každý prvek z
  $b$ má nějaký vzor v $a$. Formálně, funkce $f$ je _na_, když
  #math.equation(numbering: none, block: true)[
    $(forall y in b)(exists x in a)(f(x) = y)$.
  ]
  Když #text(fill: red)[$a = {cockroach, screwdriver, ballotbox}$] a #text(fill: blue)[$b = {circle.filled, dash.wave, note.down}$], vyberte obrázky všech
  funkcí, které jsou _na_.
  #v(12pt)
  #grid(
    align: horizon + center,
    columns: (1fr, 1fr, 1fr),

    cetz.canvas({
      import cetz.draw: content, line

      content((0, 3), name: "cockroach", [#cockroach])
      content((0, 2), name: "screwdriver", [#screwdriver])
      content((0, 1), name: "ballotbox", [#ballotbox])

      content((2, 3), name: "circle", text(fill: blue)[$circle.filled$])
      content((2, 2), name: "wave", text(fill: blue)[$dash.wave$])
      content((2, 1), name: "note", text(fill: blue)[$note.down$])

      line("cockroach", "note", mark: (end: "stealth"))
      line("screwdriver", "note", mark: (end: "stealth"))
      line("ballotbox", "wave", mark: (end: "stealth"))
    }),
    cetz.canvas({
      import cetz.draw: content, line

      content((0, 3), name: "cockroach", [#cockroach])
      content((0, 2), name: "screwdriver", [#screwdriver])
      content((0, 1), name: "ballotbox", [#ballotbox])

      content((2, 3), name: "circle", text(fill: blue)[$circle.filled$])
      content((2, 2), name: "wave", text(fill: blue)[$dash.wave$])
      content((2, 1), name: "note", text(fill: blue)[$note.down$])

      line("cockroach", "wave", mark: (end: "stealth"))
      line("screwdriver", "circle", mark: (end: "stealth"))
      line("ballotbox", "note", mark: (end: "stealth"))
    }),
    cetz.canvas({
      import cetz.draw: content, line

      content((0, 3), name: "cockroach", [#cockroach])
      content((0, 2), name: "screwdriver", [#screwdriver])
      content((0, 1), name: "ballotbox", [#ballotbox])

      content((2, 3), name: "circle", text(fill: blue)[$circle.filled$])
      content((2, 2), name: "wave", text(fill: blue)[$dash.wave$])
      content((2, 1), name: "note", text(fill: blue)[$note.down$])

      line("cockroach", "note", mark: (end: "stealth"))
      line("screwdriver", "wave", mark: (end: "stealth"))
      line("ballotbox", "circle", mark: (end: "stealth"))
    }),
  )
  #v(12pt)
][
  Rozmyslete si a *důkladně argumentujte*, jaký musí být vztah množin $a$ a $b$,
  aby _existovala aspoň jedna_ funkce $f: a -> b$, která je _na_ množinu $b$.
  Jako hint zkuste nakreslit do obrázku níže nějakou funkci _na_. Uvidíte, že to
  nejde.
  #v(12pt)
  #align(center)[
    #cetz.canvas({
      import cetz.draw: content, line

      content((0, 3), name: "cockroach", [#cockroach])
      content((0, 2), name: "screwdriver", [#screwdriver])
      content((0, 1), name: "ballotbox", [#ballotbox])

      content((2, 3), name: "circle", text(fill: blue)[$circle.filled$])
      content((2, 2), name: "wave", text(fill: blue)[$dash.wave$])
      content((2, 1), name: "note", text(fill: blue)[$note.down$])
      content((2, 0), name: "at", text(fill: blue)[$at$])
    })
  ]
  #v(12pt)
][
  Funkce $f: a -> b$, která je _prostá_ i _na_, se nazývá *bijekce*. Podobně jako
  v~úloze 5 si rozmyslete, jaký vztah mezi sebou musejí mít množiny $a$ a $b$,
  mezi kterými existuje bijekce. Bijekcím se ne nadarmo občas přezdívá
  "přejmenování prvků".
][
  *Důkladně argumentujte*, že inversní funkce k bijekci je též bijekce.
]
