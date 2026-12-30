---
id: affcdf472808
kind: bug
title: Launcher test for a slow app fails in about one run of three
seq: 1798146358
status: todo
priority: p2
labels:
    - test
created: 2026-12-30T19:43:53.903854Z
---

TestDOMLauncherSlowAppShowsSpinnerThenOpens (yoke pkg/webconsole, tag verifydom) failed in 6 of 18 runs on d45cd168. Root cause: test defect. It reads spinner, aria-busy and status in separate browser steps while the app opens after 2 seconds, so the page is sometimes gone. Read all three in one step, or hold the slow app until the test has read them.
