// Test: to, mono, placeholder, slide-note
#import "/bypst.typ": *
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
