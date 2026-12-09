// Test: to, mono, placeholder, slide-note
#import "/bypst.typ": *
#import text-helpers: *
#show: bips-theme.with(code-font: "DejaVu Sans Mono", code-inline-scale: 1.25)

#assert.eq(to, sym.arrow.r)

#bips-slide(title: "Inline helpers")[
  #slide-note(
    prefix: [Docs:],
    base: "https://example.org/",
    ("One", "one/"),
    ("Two", "two/"),
    [Plain content],
  )
  #two-columns[
    - _File_ #to _Save_
    - #mono[README.md] beside `README.md`
    - #link("https://example.org")[#mono[*example.org*]]
    - Text#footnote[A footnote below the slide note.]
  ][
    #placeholder[Screenshot to come]
  ]
]

#bips-slide(title: "Placeholder in running text")[
  Text above.
  #placeholder(height: 2cm, width: 50%)[Fixed size]
  #placeholder[Fills the rest]
  #slide-note[A note after the content still fits]
]

#bips-slide(title: "Slide note without prefix")[
  #slide-note[Only one entry]
]

// The note takes no space: a full-height block beside it stays on one page.
#bips-slide(title: "Slide note beside a full-height block")[
  #slide-note[Note]
  #two-columns[
    - Left
  ][
    #block(height: 100%, width: 100%, fill: luma(230))
  ]
]

#bips-slide(title: "Slide note mid-slide, in a column, with pause")[
  Before
  #pause
  #two-columns[
    #slide-note[Placed in a column, still at the page bottom]
    After
  ][
    #mono[right]
  ]
]

// A page margin given as one length or auto, not per side
#bips-slide(
  title: "Slide note, single margin",
  config: config-page(margin: 2cm),
)[
  #slide-note[Note]
]
#bips-slide(
  title: "Slide note, auto margin",
  config: config-page(margin: auto),
)[
  #slide-note[Note]
]
