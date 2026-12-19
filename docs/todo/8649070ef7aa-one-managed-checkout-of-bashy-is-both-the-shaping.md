---
id: 8649070ef7aa
kind: bug
title: One managed checkout of bashy is both the shaping workspace and the installed release's adapter source
seq: 4869
status: todo
priority: p1
labels:
    - shaping
created: 2026-12-19T01:19:43.570649Z
---

Found 2026-12-18. The installed bashy reads its adapter scripts from the managed bashy checkout (bashy/internal/agentos/adapter_dispatch.go, installedAdapterScript, with refreshSrcPinForAdapters moving it to the binary's release). A wish against src/bashy builds on that checkout's local branch, so shaping bashy at the current head means moving the copy the install runs from, for every session on the host. S930.1's bashy half could not go through the lane on the dev box for this reason and was written directly. Wanted: the copy a wish builds on is not the copy the installed release runs from. Needs its own review; related: af103279daf5.
