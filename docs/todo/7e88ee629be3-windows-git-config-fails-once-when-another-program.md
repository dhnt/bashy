---
id: 7e88ee629be3
kind: bug
title: 'Windows: git config fails once when another program holds the config file for a moment'
seq: 1798146251
status: todo
priority: p2
created: 2026-12-29T11:49:34.794783Z
---

Seen once on the Windows test host, 29 Dec: TestNativeSubmoduleUpdateInitRecursive failed with access denied when the config lock was renamed (yoke git/configcmd.go, pendingConfig.commit), then passed repeatedly. Nothing was changed or lost. Git for Windows repeats such a rename for a short time. Accept: a short, bounded retry in that one place, with a test that holds the file open for a moment.
