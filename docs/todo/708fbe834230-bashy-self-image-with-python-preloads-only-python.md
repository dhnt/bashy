---
id: 708fbe834230
kind: task
title: bashy self image --with python preloads only Python 3.15; frameworks pinned to <=3.13 (CrewAI 1.15.54) cannot run offline in it
seq: 578
status: todo
priority: p3
created: 2026-12-19T19:32:22.412599Z
---

From Sprint 937 code reading only (image probes stopped by the supervisor, not reproduced). internal/agentos/self_image.go preloadToolchains runs '/bashy uv python install' with yoke external/python DefaultPython = 3.15; there is no way to preload another version. CrewAI 1.15.54 supports Python 3.10-3.13, so its setup inside the air-gapped --with python image would need a network download of 3.13. The image's CPython is musl, so the framework's dependency tree also needs musllinux wheels (unverified for crewai 1.15.54: lancedb, tokenizers etc.). The preload itself depends on the pinned Alpine musl loader URL that already 404s (1a294363). Possible generic fix: --with python@3.13 (version selector), plus a wheel-availability check. Related: 1a294363, 39989a303898.
