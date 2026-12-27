---
id: 4ac1de55600d
kind: bug
title: Preserve a complete terminal picture for long ZCode sessions in Today
seq: 1798146084
status: todo
priority: p2
created: 2026-12-26T10:30:38.706274Z
---

The isolated ZCode recording was 1,600,473 bytes. Every clipped replay from 256 through 1536 KiB differed in screen or cursor; 1600 KiB replays the entire recording. Today warns about partial output. Compare a longer capture against full xterm replay and keep a screen snapshot or use a safe redraw without sending keys in watch mode.
