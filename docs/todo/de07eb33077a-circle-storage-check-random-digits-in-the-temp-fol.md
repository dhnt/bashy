---
id: de07eb33077a
kind: bug
title: 'Circle storage check: random digits in the temp folder name can change the error hint'
seq: 5220
status: done
priority: p2
labels:
    - yoke
created: 2026-12-24T18:38:47.682044Z
closed: 2026-12-24T18:39:25.903125Z
---

After the release. Old (2026-12-04), not new in rc.60.

yoke `pkg/feed/gitstore/git.go` `gitProbeReadStep` looks for "404", "403" and "401" anywhere in git's error text. That text contains the name of the probe's temp folder, `bashy-circle-store-<random digits>`. When the digits contain one of the three, the user is told "address or credential check failed" or "credential check failed" instead of "address check failed".

Seen once in the rc.60 gate on Linux: TestMCPCircleStorageRepairs, folder `...3814816404`. About 2 runs in 100.

Done when: only git's own status text counts (for example "returned error: 404"), or the folder name is taken out first; a test with 404 in the folder name gets the address hint.
