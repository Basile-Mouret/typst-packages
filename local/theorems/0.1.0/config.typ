#import "@preview/ctheorems:1.1.3": *

// ── Palette: change a color here, the whole block follows ────────────
#let c-theorem     = rgb("#2f6fb3") // blue
#let c-proposition = rgb("#2a8c8c") // teal
#let c-lemma       = rgb("#5b6fa8") // slate blue
#let c-definition  = rgb("#3a8f4f") // green
#let c-example     = rgb("#c77d1a") // orange
#let c-remark      = rgb("#7a7a7a") // grey
#let c-attention   = rgb("#c4513b") // red

// Colored box: very light background, left bar, title in the color
#let colorbox(identifier, head, color, ..args) = thmbox(
  identifier,
  head,
  fill: color.lighten(92%),
  stroke: (left: 2.5pt + color),
  radius: (right: 4pt),
  inset: (x: 1em, y: 0.75em),
  titlefmt: t => text(fill: color.darken(15%), weight: "bold", t),
  namefmt: n => text(fill: color.darken(15%))[(#n)],
  separator: [#h(0.1em).#h(0.4em)],
  ..args,
)

// Light block: just a colored bar, no background
#let colorline(identifier, head, color, ..args) = thmbox(
  identifier,
  head,
  stroke: (left: 1.5pt + color),
  inset: (x: 1em, y: 0.4em),
  titlefmt: t => text(fill: color.darken(10%), weight: "bold", t),
  namefmt: n => text(fill: color.darken(10%))[(#n)],
  separator: [#h(0.1em).#h(0.4em)],
  ..args,
)

#let theorem     = colorbox("theorem", "Theorem", c-theorem, base_level: 1)
#let proposition = colorbox("proposition", "Proposition", c-proposition, base_level: 1)
#let lemma       = colorbox("lemma", "Lemma", c-lemma, base_level: 1)
#let corollary   = colorline("corollary", "Corollary", c-theorem, base: "theorem")
#let definition  = colorbox("definition", "Definition", c-definition, base_level: 1)
#let example     = colorline("example", "Example", c-example, base_level: 1)
#let remark      = colorline(
  "remark", "Remark", c-remark, base_level: 1,
  titlefmt: t => text(fill: c-remark.darken(10%), style: "italic", t),
)
#let proof = thmproof(
  "proof", "Proof",
  titlefmt: t => text(style: "italic", t),
  separator: [.#h(0.4em)],
)
#let attention = colorbox("attention", "Attention", c-attention).with(numbering: none)

