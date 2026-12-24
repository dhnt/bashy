---
id: f94dca71fc87
kind: bug
title: 'adapters: use a ready cached adapter before trying to download the source, so commands stay fast offline'
seq: 1798145997
status: todo
priority: p1
labels:
    - adapters
    - windows
created: 2026-12-24T21:13:57.193571Z
---

internal/agentos/adapter_dispatch.go resolveAdapterScript: when no source checkout is present, every call of a Go adapter (for example bashy browser) first runs adapterSourceFetch over the network, even when a cached adapter binary is ready. When the download cannot succeed (no network, or a revision that is not reachable) each call pays for the failed attempt: seen as 7-12 s on macOS and 47 s on Windows for bashy browser --json status. Wanted: with a cached adapter that matches this release, start it at once; download only when it is missing; remember a failed attempt for a short time. Test: no source, no network, cached adapter present, the call finishes under 2 s. (Cause read from the code; proof on Windows is in progress in Sprint 973.)

Measured 2026-12-24 on a Mac with the public source of rc.60 and an empty home: first `bashy browser` call 40.9 s (rc.59: 41.6 s), silent the whole time; later calls 0.1 s. Also wanted: say on stderr within 2 s that the tool is being prepared (once, first use), and show progress.

Published rc.60 on Linux, 4 CPUs, empty home, no Go installed: first call 247.9 s (fetches the source and Go, builds the adapter), the home grows to 2.9 GB; then 0.28 s and 0.47 s. A new user can take this for a hang. Best answer to weigh: ship the common adapters ready built, so that a first call needs neither Go nor source.

Published rc.60 on the Windows test machine, empty home, two builds at once: first call 800.8 s (13 min 21 s), then 1.95 s and 1.59 s. Not compared with rc.59 on Windows.
