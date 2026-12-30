---
id: aa3ff8826c51
kind: bug
title: The release build stops when a frozen commit is not the one it builds
seq: 1798146337
status: todo
priority: p2
labels:
    - release
created: 2026-12-30T18:08:57.326579Z
---

Found on the public v1.0.0-rc.66-dev. The freeze names outpost 55287db6, but the shipped outpost is built from 7027def3 (the commit of rc.65-dev): the release takes outpost from the pin in bashy go.mod, and that pin was not moved at the freeze. No effect this time: the two commits differ only in the yoke pins, and outpost calls none of the changed yoke code. Next time a repair in outpost could be missing from a release while the notes and the tests say it is in.
Done means: the release build compares every frozen commit (yoke, ycode, outpost, examples) with what it will build and stops, naming both commits and the command that moves the pin. One test with a differing outpost pin is refused; one with equal pins passes.
