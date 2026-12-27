---
id: e4df4b22007c
kind: enhancement
title: First use of python, node, npm, rust and 15 more toolchain tools still builds a wrapper; run bashy's linked copy
seq: 1798146123
status: todo
priority: p2
created: 2026-12-27T00:27:40.727709Z
---

What is left of S990.2 (60603bbe8f05). In rc.63 the 98 optional tools start from bashy itself, but the toolchain/ wrappers still download Go and build a small program on first use. Built and tested, not merged: bashy branch s990-integration 6f975ee0 and 7fa644b1, with yoke s990-integration d5073500. Measured first use of python: Windows 398 s to 35 s, macOS 24 s to 5 s. Left: rebase on the released main, one full run including Linux, merge. git-scm keeps its wrapper on purpose.
