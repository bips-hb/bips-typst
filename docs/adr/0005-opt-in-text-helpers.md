# ADR 0005: Short-named helpers live in an opt-in module

Date: 2026-11-30

## Status

Accepted

## Context

Decks import bypst with `*`, so every exported name enters the deck's namespace.
0.7.0 added `t`, `to` and `mono`, short names a deck might define itself.
The existing color helpers `blue`, `orange`, `green` and `gray` already shadowed Typst's built-in colors, so `#rect(fill: blue)` failed in any bypst deck.

## Decision

We will export short, generic helper names only through a `text-helpers` module that `bypst.typ` exports as a module, imported with `#import text-helpers: *`.
It holds `t`, `to`, `mono` and the size helpers `small`, `tiny`, `large` and `huge`.
Helpers that would shadow Typst names get a longer name in the main export instead: the color helpers became `blue-text` and friends, since the `bips-blue` names already belong to the color values.

## Options considered

- Keep everything in the main export: no migration, but the color clash stays and each new helper widens the namespace further.
- Move the color helpers into `text-helpers` under their old names: importing the module with `*` would bring the clash back.
- Drop the color helpers in favour of `text(fill: bips-blue)[..]`: no clash, but the shorthand is used throughout existing decks.

## Consequences

- Decks using the size helpers need one more import line, and decks using the color helpers need renames (0.7.0 breaking changes).
- New helpers default to the main export only when their name is descriptive enough not to collide (`slide-note`, `placeholder`).
