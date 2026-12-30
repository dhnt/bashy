---
id: 6cb8d9d80688
kind: feature
title: 'A shaped change is tested in seconds: run only the tests the change can reach, and the full suite in the background'
seq: 1798146311
status: todo
priority: p3
labels:
    - shapeware
created: 2026-12-30T08:00:41.033832Z
---

Owner, 30 Dec 2026: a simple fix must be tested in seconds, or shaping software is not smooth. Explore differential tests and ways to isolate features and specs.
Measured on yoke pkg/webconsole (722 tests, last green full run): 677 s of test time, 5 to 6 minutes on the clock in three parallel parts plus the terminal part; 576 tests take under 1 s each; 38 tests of 5 s or more take 329 s, about half. No test uses t.Parallel. The change that raised this was one label: the 3 tests chosen by hand took 14 s with the build.
Already in bashy: bashy dag has Sources/Inputs, a fingerprint cache and --watch (re-runs affected targets); each contract assertion names its test. Missing: which files and functions each test reaches.
Outside, to check before building: test impact analysis, Bazel's affected targets, Jest's related tests, Go coverage per test, Chrome's own script coverage.
Proposal, smallest first: 1) one full run records per test the Go files, page files and script functions it used; a changed function selects its tests, a shared file such as app.css or an unknown one selects more, never fewer. 2) Shaping waits only for the selected tests plus the short minimum check for chat, Team and Sprint; the full suite follows in the background and must be green before a release or merge to main; a failure undoes the shaped change or asks. 3) Split features so that each has its own files, record and assertions; a part is tested alone with a fixed record. 4) Make the 38 slow tests fast.
First proof: replay the last 20 merged page changes and earlier known failures; the selection must contain every test that failed, in under 15 s for a one-part change.
Related: Sprint 1004 (UI change without a whole bashy build), 06f7501639b2 (slow tests, closed as wontfix).
Owner, 30 Dec: we need the mapping of specs/features, tests and source; git diff should help; do we need fast parsers? Answer so far: git diff gives the changed lines; a parser turns them into functions and style rules (go/parser for Go; try gotreesitter for JS, CSS and HTML); the mapping gives the features, assertions and tests. The mapping has two halves: assertion to test is already in each CONTRACT.md; test to source is recorded while the tests run (Go coverage, Chrome's script coverage and CSS rule usage, page files loaded), never written by hand. A changed line that no test reaches is reported as a gap.
