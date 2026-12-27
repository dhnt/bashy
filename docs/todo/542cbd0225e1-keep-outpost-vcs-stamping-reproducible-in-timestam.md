---
id: 542cbd0225e1
kind: test
title: Keep Outpost VCS stamping reproducible in timestamp-normalized release copies
seq: 1798146110
status: todo
priority: p1
labels:
    - release
created: 2026-12-26T22:03:37.766751Z
---

Host Git checks out four PowerShell scripts with CRLF per attributes. The locked image native Git refuses status in copies with normalized timestamps. Refreshing the index alone fails on a new copy. Prepare disposable sources using exact committed bytes, verify each blob, index tree = HEAD tree, both diffs clean, and repeat offline VCS stamping. Automate for host-Git-built inputs. release.yml consumes prebuilt assets.
