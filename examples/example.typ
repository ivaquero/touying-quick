#import "@local/touying-quick:0.1.0": *

#let info = (
  author: "ivaquero",
  institution: "Clayton University",
  series: "Typst Slides Tutorial",
  footer: "Clayton University",
  ending: "Thanks for Your Attention",
  lang: "en",
)

#show: touying-quick.with(
  title: "Writing a Slide Template",
  subtitle: "Typst for Academic Reports",
  info: info,
  theme: "blue", // "blue" | "red" | "green"
  bgimg: bgsky, // bgsky | bghexagon | bgbook | bgyellowish
  heading-idx: true,
  supplement: [
    == Backup Slide

    Supplementary content is shown after the ending slide.
  ],
)

= Getting Started

== What You Get

A single `#show` rule builds the title slide, the outline, a section page per
level-1 heading, the ending slide, and numbered references for equations,
theorems, tables, and code listings.

== Structure

```typst
= Section       // own page, listed in the outline
== Slide        // one slide
=== Detail      // sub-heading inside the slide
---             // next subslide, heading unchanged
```

`#pause` reveals the content that follows it on the next subslide:

- Text, math, and layout share one file. #pause
- Every save recompiles in milliseconds.

= Content Blocks

== Math

$
  V(s) = max_a sum_(s') P(s' | s, a) (R(s, a, s') + gamma V(s'))
$ <bellman>

@bellman is the recursive value equation.

== Theorems

#theorem[The Bellman operator is a contraction mapping.] <banach>

By @banach, value iteration converges.

#note[`#slide(...)` is available when a slide should not carry a heading.]

== Tables

#let data = (
  ("Tool", "Purpose"),
  ("Typst", "Typesetting"),
  ("Touying", "Slides"),
  ("Touying Quick", "Academic reports"),
)

#figure(
  tableq(data, 2),
  caption: [Template building blocks],
  supplement: "Table",
  kind: table,
) <blocks>

`tableq(data, columns)` draws a three-line table. A label makes it citable: see
@blocks.

== Code

```rust
fn value_iteration(v: &[f64]) -> f64 {
    v.iter().cloned().fold(0.0, f64::max)
}
```

Fenced blocks are painted by codly: line numbers, grey fill, rounded corners.
`code(text, lang:)` wraps a code string in an extra padded frame when you need
`width:` or `breakable:` control.

= Customising

== Styles and Labels

- `theme` picks a block under `styles.colors`; keep all 20 keys of that block.
- Fonts resolve as `styles.fonts.windows.<lang>`, then `.macos.<lang>`, then
  `styles.fonts.<lang>`.
- `names` holds the outline title and the prefix used by `@equation` links.
- Read your own files with `toml("my-styles.toml")` and pass them as
  `styles:` / `names:`.

== Summary

- One `#show` rule, three TOML files, no build step.
- Touying and Theorion names are re-exported, so `#slide`, `#pause`,
  `#theorem`, and `#tip` need no extra import.
