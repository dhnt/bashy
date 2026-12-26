---
id: 25abd164da7b
kind: bug
title: 'Release build stops: the startup limit runs the stock Linux bashy in an image with no program loader'
seq: 1798146113
status: todo
priority: p1
labels:
    - release
created: 2026-12-26T22:18:07.686831Z
---

Root cause (product tooling, S990.7, bashy 5118d7a66): release dist runs inside the sealed FROM-scratch build image and measured d.nativeBin, the stock Linux bashy. That binary is dynamic (glibc) and the image has no loader, so it cannot start: ENOENT, exit 126, no time measured. The program is fine: 55 ms over the baseline on the Linux host, limit 210 ms. Missed because the check was only run on a normal host, never in the image. Second fault: with no native product recorded the check was skipped without a word. Fix: on Linux measure this release's static bashy-scratch build of the same source, as the SPA smoke already does (stock and scratch start equally fast, 41 to 46 ms on macOS); a missing measurement is an error. Tests: TestStartupCheckRunsWhereTheBuildRuns, TestStartupCheckIsNeverSkipped, both red before. Acceptance: the sealed build passes the check in the image.

Fixed for this tag by bashy 607d996dcbc4 (branch s990-dist-startup), approved by Esme. Open, for a later release: measure the stock Linux program itself on the release host as a step of the release, with the receipt refusing when that result is missing. This time the evidence for the stock program is codex's host measurement, 55.2 ms against the 210 ms limit, recorded with the receipt. Do not close this item until that is done or split off.
