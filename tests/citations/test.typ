// Test: citation helpers (citet, citep, sideref, footcite, slide-note)
#import "/bypst.typ": *
#show: bips-theme

#bips-slide(title: "Citation helpers")[
  Prose: #citet(<knuth1984>) introduced literate programming.
  Parenthetical: a foundational work #citep(<knuth1984>).
  Footnote-style#footcite(<knuth1984>).
  Two sources, one footnote#footcite(<knuth1984>, <lamport1994>, sep: ", ").

  #slide-note(citet(<knuth1984>), citet(<lamport1994>))

  #sideref(<knuth1984>)
  #sideref(<knuth1984>, form: "prose")

  #bibliography(
    bytes(
      "@book{knuth1984, author={Knuth, Donald E.}, title={The TeXbook}, year={1984}, publisher={Addison-Wesley}} @book{lamport1994, author={Lamport, Leslie}, title={LaTeX}, year={1994}, publisher={Addison-Wesley}}",
    ),
    title: none,
    style: "springer-basic-author-date",
  )
]
