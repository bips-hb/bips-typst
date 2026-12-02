// Complete Feature Showcase — bypst
//
// This file demonstrates all major features of the BIPS theme and the
// Touying presentation framework it is built on. It serves as both a
// gallery demo and user-facing documentation.
//
// Features are annotated with their source:
//   [BIPS]   — provided by the BIPS theme (src/)
//   [Touying] — provided by the Touying package
//   [Typst]  — built-in Typst functionality
//
// Run: typst compile --root . gallery/complete.typ

#import "../bypst.typ": *
// [BIPS] t, to and mono are opt-in, since their short names could clash.
#import text-helpers: *

// [BIPS] Apply the BIPS theme with default settings.
// Optional overrides: base-size, slide-title-size, heading-*-size, etc.
// [Touying] Any Touying config dict (config-info, config-common, config-page)
// passed here is forwarded to Touying. config-info() sets the PDF document
// metadata and provides defaults for title-slide() fields not passed
// explicitly. config-common() exposes knobs like pdfpc / presenter notes.
// [BIPS] Handout mode collapses all #pause steps to one page per slide:
// compile with `typst compile --input handout=true`, or set handout: true here.
// [Touying] config-info() declares the document info once: it sets the PDF
// metadata (title/author shown in viewers) AND supplies title-slide()'s
// fallback values for title/subtitle/author/date/institution. The title slide
// below only adds what is layout-specific.
#show: bips-theme.with(
  config-info(
    title: "Bypst: The BIPS Typst Theme",
    subtitle: "A Complete Feature Showcase",
    author: "Jane Doe",
    institution: bips-en,
    date: datetime.today().display(),
  ),
  progress-bar: true,
)
// (Speaker notes have their own demo: see gallery/speaker-notes.typ.)

// ===================================================================
// TITLE SLIDE
// ===================================================================

// [BIPS] Multi-author title slide with institution affiliations.
// title/subtitle/date come from config-info() above; here we supply only the
// author list and their institutions. Use a single `author:` for one author,
// or `authors:` + `institutions:` for multiple affiliations numbered via `inst()`.
#title-slide(
  authors: (
    [Jane Doe#inst(1)],
    [John Smith#inst(2)],
    [Alice Johnson#inst(1, 2)],
  ),
  institutions: (
    bips-en,
    "University of Bremen",
  ),
  occasion: "The 27th Conference on Typst Presentations",
)

// ===================================================================
// AGENDA / OUTLINE
// ===================================================================

// [BIPS] `outline-slide` lists every `section-slide` with the number of the
// section's first slide, each entry linked to its section. Entries are sized
// to fill the slide. The slide itself is uncounted and has no page number.
#outline-slide()

// ===================================================================
// SLIDE TYPES
// ===================================================================

// [BIPS] Section slides create visual dividers. They don't consume a
// slide number and appear in the PDF outline for navigation.
// Optional trailing content appears centered below the title (the title
// alone is the PDF outline entry) — handy for a short paper title or subtitle.
#section-slide("Slide Types")[
  #small[The building blocks of a BIPS presentation]
]

// [BIPS] Content slide with title and subtitle — the workhorse slide type.
// Text formatting is auto-styled by the theme:
#bips-slide(
  title: "Text Formatting",
  subtitle: "Automatic styling from the BIPS theme",
)[
  // [BIPS] Bold and emphasis are automatically colored in BIPS blue:
  - *Bold text* renders in BIPS blue — use for key terms
  - _Emphasized text_ renders in blue italic — use for concepts
  - #link("https://typst.app")[Links] appear with a blue underline
  - Regular text uses the base gray color

  // [Typst] Standard Typst formatting works as expected:
  - Inline `code` uses Fira Mono at matching metrics
  // [BIPS] `#mono[]` works like `#strong[]`: it styles markup rather than
  // quoting it verbatim as backticks do, so it can hold links or emphasis:
  - `#mono[]` takes markup: #link("https://typst.app")[#mono[typst.app]], #mono[*bold*]
  // [BIPS] `#to` is a right arrow; Typst markup has no `->` outside math:
  - Menu paths: _File_ #to _Export_ #to _PDF_
  - Footnotes work naturally#footnote[Like this one — appears at the slide bottom.]
]

// [BIPS] Bullet, numbered and term lists share one set of metrics, so mixing
// them on a slide keeps a common rhythm.
#bips-slide(
  title: "List Types",
  subtitle: "Consistent spacing across all three",
)[
  #two-columns[
    - `-` starts a bullet list
    - `+` starts a numbered list

    + First step
    + Second step
  ][
    // [Typst] Term lists: `/ Term: definition`. Terms pick up the theme's
    // strong styling, so they render in BIPS blue.
    / Estimand: The quantity we want to estimate
    / Estimator: The rule applied to the sample
    / Estimate: The number the rule produces
  ]
]

// [BIPS] Content slide with title only (no subtitle) — renders slightly larger.
#bips-slide(title: "Color Utilities & Headings")[
  // [BIPS] Color helper functions for inline coloring:
  #blue-text[`#blue-text[]`], #orange-text[`#orange-text[]`], #green-text[`#green-text[]`], #gray-text[`#gray-text[]`], #logo-blue-text[`#logo-blue-text[]`]
  // [Typst] These demo headings are excluded from the agenda/outline() with a
  // scoped `set heading(outlined: false)` so they don't pollute the table of
  // contents (they only exist here to show heading styling).
  #set heading(outlined: false)
  = Heading level 1
  == Heading level 2
  // [BIPS] Levels 1–2 are styled in BIPS blue, level 3 in the body gray:
  === Heading Level 3
  Content below a heading. Levels 1--2 render in BIPS blue, level 3 in gray,
  with em-based sizing that scales proportionally with `base-size`.
]

// ===================================================================
// LAYOUT & UTILITIES
// ===================================================================

#section-slide[Layout & Utilities]

// [BIPS] Two-column and three-column layout helpers.
// Alternatives: Touying's `components.side-by-side[][]` or Typst's built-in
// `grid()` work the same way inside a slide body.
// See https://typst.app/docs/reference/layout/grid/
#bips-slide(title: "Multi-Column Layouts")[
  // [BIPS] `two-columns[][]{:}` — equal widths by default
  #two-columns[
    *Left column*

    Default 1fr / 1fr split. Useful for text + image or side-by-side comparisons.
  ][
    *Right column*

    Custom widths: `two-columns(columns: (2fr, 1fr))[...][...]`
  ]

  #v(1em)

  // [BIPS] `three-columns[][][]` — three equal columns
  #three-columns[
    #blue-text[Column A]
  ][
    #orange-text[Column B]
  ][
    #green-text[Column C]
  ]
]

// [Touying] `composer:` is Touying's native way to split a whole slide into
// panes — the trailing content blocks become the panes. Both this and
// `two-columns(columns: ...)` take arbitrary widths, so the choice is about
// mechanism, not capability: `composer` is convenient when the entire slide is
// multi-pane, while `two-columns`/`three-columns` are grid helpers you can nest
// anywhere inside a body. See https://touying-typ.github.io/docs/tutorials/layout
#bips-slide(title: "Composer Panes", composer: (2fr, 1fr))[
  *Wide pane (2fr)*

  The whole slide body is split by `composer: (2fr, 1fr)`; the two trailing
  content blocks fill the two tracks.
][
  *Narrow pane (1fr)*

  Convenient when the entire slide is multi-pane, with no helper call in the body.
]

// [Touying] `components.adaptive-columns` auto-flows a single long block into as
// many balanced columns as fit — unlike `two-columns`/`three-columns`, where you
// place content into a fixed number of columns yourself. Useful for long lists,
// glossaries, or a long agenda that would overflow one column.
#bips-slide(title: "Adaptive Columns")[
  #components.adaptive-columns[
    - Bias
    - Variance
    - Overfitting
    - Underfitting
    - Regularization
    - Cross-validation
    - Residuals
    - Collinearity
    - Heteroscedasticity
    - Interaction
    - Confounding
    - Likelihood
    - Deviance
    - Link function
    - Offset
    - Bootstrap
  ]
]

// [BIPS] Callout blocks — styled boxes for notes, tips, warnings, etc.
// Left: per-type shorthands. Right: the general callout() with title: and a
// custom icon: override.
#bips-slide(title: "Callout Blocks")[
  #two-columns(gutter: 1.5em)[
    #callout-note[`callout-note` shorthand]
    #callout-tip[`callout-tip` shorthand]
    #callout-warning[`callout-warning` shorthand]
    #callout-important[`callout-important` shorthand]
  ][
    #callout[Default `callout()` is a neutral shaded box]

    #callout(type: "tip", title: "Pro Tip")[
      `title:` adds a header line
    ]

    #callout(type: "note", icon: emoji.rocket)[
      `icon:` overrides the default per-type icon
    ]
  ]
]

// [BIPS] Cards — a titled panel for framing a definition or result, in the
// spirit of a Beamer theorem block. Heavier than a callout, and icon-free.
#bips-slide(title: "Cards")[
  #card(title: "Definition")[
    An *estimand* is the quantity a study sets out to estimate, stated
    independently of the data or the method used to get at it.
  ]
  #two-columns(gutter: 1.5em)[
    #card(title: "Result", color: bips-green)[
      `color:` recolors the title bar and the body tint together.
    ]
  ][
    #card[Without `title:`, a card is a plain shaded panel.]
  ]
]

// [BIPS] Block quotes get a thin left rule and a small blue attribution — a
// theme show rule, so plain `#quote(block: true)` markup is all it takes.
#bips-slide(title: "Quotes")[
  #quote(block: true, attribution: [Tukey, 1962])[
    Far better an approximate answer to the right question, which is often
    vague, than an exact answer to the wrong question.
  ]
]

// [BIPS] Images and figures — standard Typst image inclusion.
#bips-slide(title: "Images & Figures")[
  // [Typst] Basic image inclusion with sizing:
  #two-columns[
    #align(center)[
      #image("/logo.png", height: 50%)
    ]
    Images are included with `#image()` and sized
    via `width` or `height`.
  ][
    // [Typst] `figure()` adds numbering and captions. [BIPS] The theme sets
    // captions at `caption-scale` (0.8) of the surrounding text size.
    #figure(
      image("/logo.png", width: 50%),
      caption: [The BIPS logo],
    )
  ]
]

// [BIPS] `#placeholder[]` reserves space for a figure that does not exist
// yet, labelled with what goes there. Swap in `image(...)` once it does.
#bips-slide(title: "Placeholders for Figures")[
  // [BIPS] `#slide-note()`: one grey line at the slide bottom, entries side by
  // side. `(label, url)` pairs become links with `base` prepended. Write it
  // first, so it claims its space before the placeholder fills the rest.
  #slide-note(
    prefix: [Typst docs:],
    base: "https://typst.app/docs/reference/",
    ("image", "visualize/image/"),
    ("figure", "model/figure/"),
  )
  #two-columns(columns: (1fr, 1.4fr))[
    While drafting, plan the layout before the figures exist.

    The default `height: 1fr` fills the space left in the column or slide.
  ][
    #placeholder[Screenshot: the export dialog]
  ]
]

// [BIPS] `show-line: false` hides the gradient separator under the title.
// Useful for transparent graphics or logos where the line would be
// distracting. Logo and page number stay on; the counter keeps running.
// (For a truly chrome-free full-bleed image, use `empty-slide` — see below.)
#bips-slide(
  title: "Hidden Divider Line",
  show-line: false,
  content-align: center + horizon,
)[
  #image("/logo.png", height: 70%)
]

// [BIPS] Tables and math — styled automatically by the theme.
#bips-slide(title: "Tables & Mathematics")[
  // [Typst] Tables are auto-styled with BIPS blue header row and subtle borders:
  #two-columns[
    #table(
      columns: 3,
      [*Method*], [*MSE*], [*AUC*],
      [Random Forest], [0.042], [0.91],
      [Gradient Boosting], [0.038], [0.93],
      [Neural Net], [0.035], [0.94],
    )
  ][
    // [Typst] Display and inline math:
    The estimator is unbiased:

    $ hat(theta)_n = 1/n sum_(i=1)^n X_i $

    with variance $"Var"(hat(theta)_n) = sigma^2 / n$.
  ]
]

// [BIPS] Text size utilities and compact spacing.
#bips-slide(title: "Text Sizes & Compact Spacing")[
  Normal body text at the default `base-size` (18pt).

  // [BIPS] `#small[]` and `#tiny[]` scale proportionally with base-size:
  #small[`#small[]` — useful for source attributions or secondary information.]

  #tiny[`#tiny[]` — the smallest preset, for disclaimers or fine print.]

  #v(0.5em)

  // [BIPS] `#compact[]` reduces list/enum spacing for dense content:
  #two-columns[
    *Normal spacing:*
    - Item A
    - Item B
    - Item C
  ][
    *Compact spacing:*
    #compact[
      - Item A
      - Item B
      - Item C
    ]
  ]
]

// [BIPS] Vertical fill and content alignment.
#bips-slide(title: "Vertical Fill & Alignment")[
  Top-aligned content (the default).

  // [BIPS] `#vfill` is shorthand for `v(1fr)` — pushes content apart:
  #vfill

  Bottom content, pushed down by `#vfill` between the two blocks.
]

// ===================================================================
// ANIMATIONS (TOUYING)
// ===================================================================

#section-slide[Animations]

// [Touying] `#pause` — the simplest animation. Content before each #pause
// appears on the current subslide; content after appears on the next click.
// Slide numbers stay consistent across all subslides.
#bips-slide(
  title: "Incremental Reveals with #pause",
  subtitle: "Touying's simplest animation primitive",
)[
  - This point is visible from the start
  #pause
  - This appears on click 2
  #pause
  - This appears on click 3

  #pause
  Equations can also be revealed: $E = m c^2$
]

// [Touying] `#uncover()` and `#only()` — fine-grained subslide control.
// Unlike #pause (which is sequential), these target specific subslides.
#bips-slide(
  title: "Fine-Grained Animations",
  subtitle: "Touying: #uncover and #only",
)[
  // [Touying] `uncover("2-")` makes content invisible (but space-reserving)
  // until subslide 2. Subslide specs: "2", "2-", "2-4", "-3".
  Always visible content.
  #pause

  #uncover("3-")[This appears from subslide 3 onward.]

  #only("2")[_This text is only on subslide 2 — then it vanishes._]
]

// [Touying] `#alternatives` — replace content in-place across subslides.
// Useful for showing different versions of the same element.
#bips-slide(
  title: "Replacing Content with #alternatives",
  subtitle: "Touying: swapping content in-place",
)[
  The current analysis method is:

  #alternatives[
    *Step 1:* Data collection and cleaning
  ][
    *Step 2:* Exploratory analysis and visualization
  ][
    *Step 3:* Model fitting and validation
  ]

  #small[(Switch slides to cycle between steps)]
]

// [Touying] `#meanwhile` — synchronize multi-column animations.
// The right column starts fresh when #meanwhile is reached.
#bips-slide(
  title: "Multi-Column Animations",
  subtitle: "Touying: #pause in grids with #meanwhile",
)[
  #grid(columns: (1fr, 1fr))[
    *Left column:*
    - Data collection
    #pause
    - Preprocessing
    #pause
    - Feature engineering
  ][
    #meanwhile
    *Right column* appears at the same time as the left column begins.
    - Synchronized content across columns
  ]
]

// [Touying] `#pause` works inside math environments too.
#bips-slide(
  title: "Step-by-Step Equations",
  subtitle: "Touying: #pause inside math blocks",
)[
  Completing the square:

  $
      f(x) & = x^2 + 4x + 4 \
    #pause & = (x + 2)^2
  $

  #pause
  Therefore, the vertex is at $x = -2$.
]

// ===================================================================
// CUSTOMIZATION
// ===================================================================

#section-slide[Customization]

#bips-slide(
  title: "Per-Slide Overrides",
  subtitle: "BIPS theme: text-size, title-size, code-block-scale",
  text-size: 16pt,
  code-block-scale: 1, // Keep code block at 100% so it's not too small
)[
  // [BIPS] Individual slides can override text-size, title-size,
  // subtitle-size, code-block-scale, and code-inline-scale.
  This slide uses `text-size: 16pt` (default is 18pt), which allows
  fitting more content when needed.\
  You can adjust global defaults:

  // [Typst] Code blocks are auto-styled with Fira Mono:
  ```typst
  #show: bips-theme.with(
    base-size: 20pt,          // Scale everything up
    heading-1-size: 24pt,     // Explicit heading override
    code-block-scale: 0.75,   // Smaller code blocks
  )
  ```

  Or override defaults per slide

  ```typst
    #bips-slide(
      title: "Per-Slide Overrides",
      subtitle: "BIPS theme: text-size, title-size, code-block-scale",
      text-size: 16pt,
      code-block-scale: 1, // Keep code block at 100% so it's not too small
    )[...]
  ```
]

#bips-slide(title: "Progress bar")[
  Enable with `#show: bips-theme.with(progress-bar: true)`. The bar spans the bottom
  edge and fills as the deck advances.

  - Shown only on counted content slides
  - Title, section and thanks slides stay clean
  - Override per slide with `base-slide(progress-bar: false)`
]

// [BIPS] Section slide without logo — `show-logo: false`.
#section-slide("Special Slides", show-logo: false)

// [BIPS] Empty slide — no logo, no page number, no branding.
// Useful for full-bleed images, transitions, or special layouts.
// `content-align` centers content without a manual `#align` wrapper.
#empty-slide(content-align: center + horizon)[
  _This is an empty slide_ — no logo, no page number.

  Useful for full-bleed images or transition screens.
]

// [BIPS] A full-frame image that should still occupy a slide number.
// `count: true` advances the counter (so the slides before and after stay
// sequential and the audience infers this slide's number), while
// `page-number: false` hides the number that the edge-to-edge image would
// otherwise cover. `show-logo: false` keeps it truly full-frame. `count` and
// `page-number` are independent toggles, so any combination is possible.
#empty-slide(
  count: true,
  page-number: false,
  show-logo: false,
  content-align: center + horizon,
)[
  #image("/logo.png", height: 90%)
]

// [BIPS] Thanks/contact slide with QR code.
// Use `qr-url:` to generate a QR code, or omit it to show the BIPS website.
#thanks-slide(
  thanks-text: "Thank you for your attention!",
  contact-author: "Dr. Jane Doe",
  email: "jane.doe@leibniz-bips.de",
  qr-url: "https://github.com/bips-hb/bips-typst",
)
