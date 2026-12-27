---
id: e80b66cf7c36
kind: bug
title: Three genie approval tests cannot finish when an agent runs them
seq: 1798146072
status: done
priority: p2
created: 2026-12-26T01:58:43.372359Z
closed: 2026-12-27T04:56:48.264646Z
---

Moved from 988 to 990, 2026-12-26: it explains the starter-gate members row failing under an agent on the Mac (S990.3 RC check).

## Merged, 2026-12-26

On public main after rc.63: yoke cd49d0a5, ycode 04854bf6, outpost 5bbe4bb2, bashy c592cf69. The full agentos suite, command and release-tool tests pass on the Linux gate host; all six release targets are within their new size limits (about 17 MB smaller each). Goes out with the next release.
