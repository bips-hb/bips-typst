# bypst Gallery

Ready-to-use examples showcasing different features of the bypst theme.

## Examples

| File | Description |
|------|-------------|
| `basic.typ` | Minimal starter template — copy this for your first presentation |
| `complete.typ` | Full feature showcase: text formatting, columns, callouts, images, tables, math, animations, customization |
| `bibliography.typ` | Citations and reference management with `.bib` files |
| `aspect-ratio.typ` | Using 4:3 format instead of the default 16:9 |
| `lecture-demo.typ` | Realistic 60-slide lecture for scale testing |
| `speaker-notes.typ` | Speaker notes via pdfpc — presenter console plus an inline-notes preview |
| `typst-basics.typ` | Native Typst features: quotes, term lists, tables, figures, footnotes, code, links, refs |
| `diagrams.typ` | Drawing and diagrams with CeTZ and Fletcher (TikZ-style) |
| `dataviz.typ` | ggplot2-style grammar-of-graphics plots with gribouille |
| `bilingual.typ` | One source, two languages via `#t[English][German]`: `just all` builds `bilingual.pdf` and `bilingual-de.pdf` (`--input lang=de`) |
| `german.typ` | German-language deck — one `#set text(lang: "de")` localizes Typst and the theme together |
| `knitr.Rtyp` | R code chunks and inline results via knitr — build with `just knitr` (needs R and knitr >= 1.52) |

## Quick Start

```bash
# Compile a single example (from project root)
typst compile --root . gallery/basic.typ

# Watch for live preview
typst watch --root . gallery/basic.typ

# Compile all examples
just all
```

## Creating Your Own

1. Copy `basic.typ` as your starting point
2. Import the theme: `#import "@preview/bypst:0.8.0": *`
3. Refer to `complete.typ` for feature examples
4. Compile and present!
