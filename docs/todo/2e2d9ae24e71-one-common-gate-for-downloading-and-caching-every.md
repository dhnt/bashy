---
id: 2e2d9ae24e71
kind: enhancement
title: 'One common gate for downloading and caching: every bashy download goes through it'
seq: 1798145998
status: todo
priority: p1
labels:
    - download
    - cache
created: 2026-12-24T21:16:19.809242Z
---

Owner request, 2026-12-24.

Today: tools go through yoke pkg/binmgr (checksum, shared cache, offline mode; about 50 packages use binmgr or pkg/artifact), but adapter source goes through pkg/src, and other code still opens its own HTTP downloads or picks its own cache folder. The rules differ, so the same mistake returns in new places (example: f94dca71, a ready cached adapter is ignored until a slow download has failed).

Rules of the gate, the same for every caller:
1. Look in the cache first; a ready, matching item starts at once with no network.
2. Download only what is missing, pinned by version and checksum; verify before use.
3. One download at a time per item (lock); others wait for it and share the result.
4. A clear time limit; remember a failed try briefly, so the next call does not wait again.
5. Offline mode is honoured everywhere.
6. One cache place, listed and cleaned by one command; never remove what is in use.
7. An error names the cause and the next command.

Way: extend pkg/binmgr, no new mechanism. First step: list the callers that bypass it and decide which ones belong (API calls and page fetches do not). Then f94dca71 as the first caller moved, then the others one by one. A test fails when new code downloads a tool or source outside the gate. Moving many callers is a mass change: written plan and own sprint first. After rc.60.
