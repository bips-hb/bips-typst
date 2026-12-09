# ADR 0006: Develop on main, mark releases with tags

Date: 2026-12-09

## Status

Accepted

## Context

Until 0.7.0, `main` held exactly the published release and all work happened on `dev`.
Each release squash-merged `dev` into `main`, after which `dev` was recreated from `main` and the old one kept as an archive.
That meant two long-lived branches to keep in sync, a squash commit per release that hid the history, and a release procedure of eleven steps.
GitHub visitors also saw a `main` that lagged behind the code being worked on.

## Decision

We will develop on `main`, with short-lived feature branches as needed.
The version in `typst.toml` is set to the next release when a cycle begins, so it is always equal to or ahead of the latest version on Typst Universe.
A release is the commit that was published to `typst/packages`, marked with a `vX.Y.Z` tag and a GitHub release.
We will not bump the version on every push: versions published to Typst Universe stay consecutive.

## Options considered

- Keep `main` as the published release and develop on `dev`: `main` always matches Universe, but at the cost described above.
- Bump the version on every push: GitHub always carries a fresh number, but most of those versions would never be published, leaving gaps between Universe releases.

## Consequences

- The README on GitHub documents the upcoming release, and its `@preview/bypst:X.Y.Z` examples do not resolve until that version is published. The README notes this and links to Typst Universe, and the shipped README always matches its package.
- CI does not depend on the unreleased version: gallery and test files import `/bypst.typ`, and `compile-check` rewrites the template imports to it.
- Work merged to `main` while a `typst/packages` PR is under review is not part of that release, so the tag goes on the commit that was published, not on `main`'s head.
