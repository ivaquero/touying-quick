# Touying Quick

Touying Quick is a Typst slide template built on
[Touying](https://github.com/touying-typ/touying). It provides a fast academic report setup with a title slide, outline slide, Metropolis-based theme, background images, localized labels, equation references, theorem environments, styled code blocks, and optional supplementary slides.

## Features

- One-call setup through `touying-quick.with(...)`.
- Automatic title slide, outline slide, and ending slide.
- Metropolis theme with configurable colors, footer, logo, and background image.
- English and Chinese labels by default, with custom language support through TOML.
- Heading-based slide structure powered by Touying.
- Chapter-like equation numbering and references.
- Table and code helpers for academic slides.
- Optional supplementary content after the ending slide.

## Installation

### From Typst Universe

```typst
#import "@preview/touying-quick:0.5.0": *
```

### From a Local Checkout

Clone this repository into Typst's local package directory:

- Linux:
  - `$XDG_DATA_HOME/typst/packages/local`
  - `~/.local/share/typst/packages/local`
- macOS: `~/Library/Application Support/typst/packages/local`
- Windows: `%APPDATA%/typst/packages/local`

Then import the local package:

```typst
#import "@local/touying-quick:0.1.0": *
```

The local package keeps the version at `0.1.0` for development convenience.

## Quick start

```typst
#import "@preview/touying-quick:0.5.0": *

#show: touying-quick.with(
  title: "My First Deck",
  subtitle: "Typst in five minutes",
  info: (
    author: "Ada Lovelace",
    institution: "Analytical Engine Society",
    series: "Weekly Seminar",
    footer: "AES 2026",
    ending: "Thanks for Your Attention",
    lang: "en",
  ),
)

= Introduction

== Why Typst?

- Text, math, and layout in one file. #pause
- Every save recompiles in milliseconds.

$ E = m c^2 $ <energy>

@energy is the mass-energy equivalence.
```

Compile with `typst compile main.typ`. Touying, Theorion, and the Metropolis
theme are re-exported through the package, so `#slide`, `#pause`, `#theorem`,
`#tip`, `emoji`, and `outline` need no extra import.

## Slide structure

| Syntax                  | Meaning                                                                                                                                     |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `= Title`               | Section: divider page plus one outline entry                                                                                                |
| `== Title`              | Slide                                                                                                                                       |
| `=== Title`             | Sub-heading inside the slide, numbered `1.1.1.` (only levels 1–2 start slides)                                                              |
| `---`                   | Next subslide, heading unchanged                                                                                                            |
| `#pause`                | Reveal the content after it on the next subslide                                                                                            |
| `== T <touying:hidden>` | Title keeps its text but loses number, outline entry, and bookmark; also `touying:unnumbered`, `touying:unoutlined`, `touying:unbookmarked` |

Deck order is fixed: title → outline (sections only) → your content → ending
slide → `supplement`.

## Options

| Parameter     | Default          | Effect                                                                    |
| ------------- | ---------------- | ------------------------------------------------------------------------- |
| `title`       | `""`             | Title slide heading.                                                      |
| `subtitle`    | `""`             | Falls back to `info.series` when empty.                                   |
| `heading-idx` | `true`           | Numbers headings `1.` / `1.1.` and enables per-section equation numbers.  |
| `bgimg`       | `bgsky`          | Page background; also `bghexagon`, `bgbook`, `bgyellowish`, or any path.  |
| `theme`       | `"blue"`         | Key under `styles.colors`: `blue`, `red`, `green`.                        |
| `info`        | `default-info`   | Document metadata.                                                        |
| `styles`      | `default-styles` | Fonts, sizes, spaces, colors.                                             |
| `names`       | `default-names`  | Localized labels.                                                         |
| `logo`        | `emoji.bookmark` | Element drawn in the top-right corner.                                    |
| `supplement`  | `[]`             | Content after the ending slide: backup slides, appendix, `#include(...)`. |
| `lang`        | `none`           | `en` or `zh` out of the box; `none` reads `info.lang`.                    |

## Configuration

The defaults live in `0.1.0/src/config/`. Copy a file, edit it, and pass the
result in:

```typst
#show: touying-quick.with(
  info: toml("my-info.toml").talk,
  styles: toml("my-styles.toml"),
  names: toml("my-names.toml"),
)
```

- **info** — the template reads `author`, `institution`, `series`, `footer`,
  `ending`, and `lang` directly, so a custom dictionary must carry all six; merge
  instead of replacing with `default-info + (author: "Ada Lovelace")`. `header`
  is reserved and not read yet.
- **styles.fonts** — resolved as `windows.<lang>`, then `macos.<lang>`, then
  `<lang>`. The branch depends on which keys exist, **not** on your operating
  system, so on Linux the `windows` list applies; keep families your machine
  actually has. Roles read by the template: `title`, `subtitle`, `author`,
  `context`, `footer`, `ending` (`math` for `ctext`, `contents` reserved).
- **styles.sizes** — `title`, `subtitle`, `author`, `heading-1`…`heading-4`,
  `context`, `footer`, `ending`, in pt.
- **styles.spaces** — `par-indent`, `par-leading`, `par-spacing`, `list-indent`,
  `block-above`, `block-below` in em; `contents-indent` in pt.
- **styles.colors** — every theme needs all twenty keys: the bare name plus
  `-dark`, `-darkest`, `-light`, `-lightest` for `primary` (section headings),
  `secondary` (slide headings), `tertiary`, and `neutral`. Copy an existing block
  and change the hex values; a missing key stops the compile.
- **names** — `sections.<lang>.outline` titles the outline page and
  `blocks.<lang>.equation` prefixes equation references (`" Eq. "`); the other
  `blocks.*` keys are placeholders for your own labels. Whatever `lang` you pick
  must exist in `names` **and** in `styles.fonts`.
- **Chinese** — `lang: "zh"` works as shipped: the outline reads `主要内容` and
  equation references `式 (1.1)`, with KaiTi/SimSun from `fonts.*.zh`.

## Helpers

| Name                                                     | Purpose                                                                              |
| -------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| `tableq(data, k, inset:, stroke-color:)`                 | Three-line table from an array of row tuples, `k` columns, centered.                 |
| `table-three-line(color)` / `table-no-left-right(color)` | `stroke:` functions for `table`.                                                     |
| `code(text, lang:, breakable:, width:)`                  | Wraps a code **string** in an extra padded frame, for `width:`/`breakable:` control. |
| `ctext(label, size:, font:)`                             | CJK text inside formulas.                                                            |
| `bibx(bib, main: false)`                                 | Show a bibliography entry once; `main: true` marks the slide that owns it.           |
| `tip` / `note` / `quote` / `warning` / `caution`         | Coloured callout blocks.                                                             |

Theorem environments come from Theorion: `theorem`, `definition`, `lemma`,
`corollary`, `proposition`, `example`, `remark`, `proof`. Label them and
reference with `@` to get `Theorem 2.1`.

## Behaviour worth knowing

- Fenced blocks and `raw(..., block: true)` render through codly: line numbers,
  grey fill, rounded corners, no language badge.
- Table and figure captions render as plain text without a number, while code
  listings keep their `Listing 1:` prefix; cross references resolve either way
  (`@label` → `Table 1`).
- Equation numbers are `(section.index)`, so they rely on numbered headings;
  `heading-idx: false` collapses the section part to `0`.
- A missing font family is substituted without failing the compile — check the
  PDF after editing `styles.fonts`.

## Repository layout

```text
0.1.0/typst.toml            package metadata, template entry
0.1.0/template/main.typ     starter deck created by `typst init`
0.1.0/src/lib.typ           the touying-quick template
0.1.0/src/deps.typ          dependencies, default config, background paths
0.1.0/src/referable.typ     heading, equation, reference, caption, code styles
0.1.0/src/utils.typ         font lookup, tables, code, callout aliases
0.1.0/src/config/           info.toml, names.toml, styles.toml, backgrounds
examples/example.typ        self-contained tour of every feature
```

Build the tour (PDF output is git-ignored):

```bash
typst compile examples/example.typ examples/example.pdf
```

## Credits and license

Thanks to [@OrangeX4](https://github.com/OrangeX4) for
[touying](https://github.com/touying-typ/touying) and
[theorion](https://github.com/OrangeX4/typst-theorion), and to
[@Dherse](https://github.com/Dherse) for [codly](https://github.com/Dherse/codly).
MIT — see [LICENSE](LICENSE).
