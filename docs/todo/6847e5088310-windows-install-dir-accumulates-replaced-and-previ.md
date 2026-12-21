---
id: 6847e5088310
kind: bug
title: Windows install dir accumulates .replaced-* and .previous-* copies of bashy/bash/sh across upgrades (7 GB on the QA host)
seq: 5016
status: todo
priority: p2
labels:
    - windows
created: 2026-12-21T22:27:58.54895Z
---

rc.59 QA, Windows QA host after many upgrades: %LOCALAPPDATA%\outpost holds about 30 files like bashy.exe.replaced-<n>, bashy.exe.previous-.pair-generation-<n>, bash.exe.replaced-<n>, sh.exe.replaced-<n>, bashy.exe.bak-*, bashy.exe.old; the dir is 7011 MB (bashy.exe is about 258 MB). outpost's CleanupStaleSwaps (internal/agent/upgrade/swap_windows.go) removes <current>.replaced-* only for the binary it is called with, at daemon start; the sibling bashy/bash/sh swaps from paired upgrades and the installer's leftovers are not cleaned. Classification: product (disk leak on Windows upgrade paths). Fix direction: clean every product member's .replaced-*/.previous-pair-generation-* once no process holds them, keep exactly one .previous per member.
