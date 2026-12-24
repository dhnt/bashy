---
id: c8675c9a7a68
kind: bug
title: 'yoke pkg/chat TestInteractiveTrustLayers/attended fails on the macOS dev box at yoke bcb23960 (base, pre-existing): ''claude never opened a control channel'' after agentpty falls back from a unix socket whose path is too long (bind: invalid argument under the per-test TMPDIR). Root cause to confirm: the file-control fallback path is not honoured by the attended launch. Found by Sprint 849 merge of weave 132/133.'
seq: 4302
status: done
priority: p2
created: 2026-12-13T15:51:12.05024Z
closed: 2026-12-24T09:47:10.198933Z
---
