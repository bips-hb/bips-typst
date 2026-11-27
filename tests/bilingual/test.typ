// Test: t[en][de] follows text.lang, falls back to English
#import "/bypst.typ": *
#show: bips-theme.with(
  config-info(title: t[Results][Ergebnisse]),
  lang: "de",
)

#context assert.eq(text.lang, "de")

#title-slide()

#bips-slide(title: t[Menus][Menüs])[
  - #t[English][Deutsch]
  - #t[Only English, highlighted in German decks]
  #set text(lang: "fr")
  - #t[English for any other language][Deutsch]
]
