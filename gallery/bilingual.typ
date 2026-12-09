// Bilingual deck — one source file, an English and a German PDF.
//
// Every translatable passage is written `#t[English][German]`. Which one shows
// is decided by the deck language, which `bips-theme(lang: auto)` reads from
// the `lang` input when one is given:
//
//   typst compile --root . gallery/bilingual.typ                 # English
//   typst compile --root . --input lang=de gallery/bilingual.typ gallery/bilingual-de.pdf
//
// `just all` builds both. The same language setting also drives Typst's own
// output and the theme's strings, as gallery/german.typ shows for a German-only
// deck.

#import "../bypst.typ": *
// [BIPS] t, to and mono are opt-in, since their short names could clash.
#import text-helpers: *

#show: bips-theme.with(
  // [BIPS] `t` works anywhere content goes, including the document info.
  config-info(
    title: t[One Source, Two Languages][Eine Quelle, zwei Sprachen],
    subtitle: t[Bilingual slides with bypst][Zweisprachige Folien mit bypst],
    author: "Erika Exampleface",
    date: datetime.today().display(),
  ),
)

#title-slide()

#bips-slide(title: t[Writing Bilingual Text][Zweisprachiger Text])[
  // [BIPS] English first, German second.
  #t[Each passage carries both languages:][Jede Passage enthält beide Sprachen:]

  ```typst
  #bips-slide(title: t[Results][Ergebnisse])[
    - #t[Primary outcome][Primärer Endpunkt]
  ]
  ```

  - #t[Titles, list items and table cells are all content, so `t` fits anywhere][Titel, Listenpunkte und Tabellenzellen sind Inhalt, `t` passt also überall]
  - #t[Languages other than German get the English text][Andere Sprachen als Deutsch erhalten den englischen Text]
  - #t[Markup inside works as usual: _File_ #to #mono[slides.typ]][Markup darin funktioniert wie gewohnt: _Datei_ #to #mono[slides.typ]]
]

#bips-slide(title: t[Choosing the Language][Die Sprache wählen])[
  #t[The first of these that is set decides:][Es entscheidet die erste gesetzte Angabe:]

  + #t[`bips-theme(lang: "de")` in the file][`bips-theme(lang: "de")` in der Datei]
  + #t[`--input lang=de` on the command line][`--input lang=de` auf der Kommandozeile]
  + #t[`#set text(lang: "de")` in the file][`#set text(lang: "de")` in der Datei]

  #vfill
  // [BIPS] Leaving the language to the command line keeps one file for both.
  #callout-tip[
    #t[Leave `lang` unset in the file and build each language from the command line.][Lasst `lang` in der Datei offen und baut jede Sprache über die Kommandozeile.]
  ]
]

#bips-slide(title: t[Missing Translations][Fehlende Übersetzungen])[
  // [BIPS] A passage without German renders its English text highlighted in
  // the German build, so gaps are visible when proofreading the PDF.
  - #t[This item is translated][Dieser Punkt ist übersetzt]
  - #t[This item is not, so the German build highlights it]

  #t[Compare this slide in both PDFs.][Vergleicht diese Folie in beiden PDFs.]
]

#bips-slide(title: t[Reveals][Schrittweise Aufdecken])[
  // [Touying] Without `--input lang=..`, `t` resolves its text in `context`,
  // which hides a `#pause` inside it. Reveals between `t` calls always work.
  - #t[First point][Erster Punkt]
  #pause
  - #t[Second point, revealed on click][Zweiter Punkt, per Klick aufgedeckt]
  #pause
  - #t[`#pause` goes between `t[..]` calls, not inside one][`#pause` steht zwischen `t[..]`-Aufrufen, nicht darin]
]

#bips-slide(
  title: t[What Else Follows the Language][Was sich außerdem anpasst],
)[
  #two-columns[
    // [Typst] Figure supplements and quotation marks follow `text.lang` too.
    #figure(
      image("/logo.png", width: 50%),
      caption: t[The bundled placeholder logo][Das mitgelieferte Platzhalter-Logo],
    )
  ][
    - #t[Figure and table supplements][Präfixe von Abbildungen und Tabellen]
    - #t[Quotation marks:][Anführungszeichen:] #quote[#t[text][Text]]
    - #t[The theme's own strings: the thank-you slide, contact block and institution name][Die Texte des Themes: Dankesfolie, Kontaktblock und Institutsname]
  ]
]

#thanks-slide(contact-author: "Erika Exampleface")
