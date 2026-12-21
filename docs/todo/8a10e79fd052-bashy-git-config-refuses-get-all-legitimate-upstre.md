---
id: 8a10e79fd052
kind: bug
title: bashy git config refuses --get-all (legitimate upstream git flag)
seq: 4944
status: done
priority: p0
labels:
    - git
created: 2026-12-21T09:02:13.812721Z
---

Agent ran: git config --global --get-all credential.https://github.com.helper (upstream git documents --get-all: all values for a multi-valued key). bashy git answered 'unknown flag: --get-all' and ran nothing. Expected: print every value, one per line, exit 1 when the key is unset. Task: verifying the credential helper after gh auth setup-git. Fix: support --get-all in the bashy git config applet with a test against upstream behaviour.

Resolved 2026-12-21: yoke edd972a7 adds ConfigGetAll (system, global, local order; --global reads only the global file); bashy cbe4dccc adds --get-all to git config. Output and exit status match host git on the dev box for set, global-only and unset keys. Tests: yoke TestConfigGetAllMultiValued, bashy TestGitConfigGetAll.
