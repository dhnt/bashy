---
id: 7a1c985d3c45
kind: bug
title: 'ycode example ollm-list does not build: its replace still points at coreutils/external/ollama'
seq: 1798145999
status: todo
priority: p2
labels:
    - ycode
    - examples
created: 2026-12-24T21:29:33.675555Z
---

ycode examples/ollm-list go.mod replaces github.com/ollama/ollama with ../../../coreutils/external/ollama/src. That folder is no longer in coreutils; the copy lives in yoke/external/ollama/src. Not caused by rc.60. Point the replace at the yoke copy (or a published version), build it, and add the example to the ycode checks so it cannot break unseen again.
