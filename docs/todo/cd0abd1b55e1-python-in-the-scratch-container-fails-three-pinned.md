---
id: cd0abd1b55e1
kind: task
title: 'Python in the scratch container fails: three pinned Alpine packages are gone (404)'
seq: 1798146102
status: done
created: 2026-12-26T21:08:04.502098Z
assignee: pool-kjfsijgwvmotofsu
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-27T02:19:14.201211Z
closed_by: pool-kjfsijgwvmotofsu
---

Root cause (product, pin source): yoke pkg/muslrt/muslrt.go pins exact Alpine v3.24 packages on dl-cdn.alpinelinux.org. Alpine deletes the old revision when a new one is out. musl-1.2.6-r2, libssl3-3.5.9-r0 and libcrypto3-3.5.9-r0 are now 404 on x86_64 and aarch64, so 'self image --with python', and PowerShell on a Linux without libc, cannot fetch them. Not caused by a bashy change; rc.61 has it too. Fix: musl-1.2.6-r3, libssl3 and libcrypto3 3.5.10-r0. Each sha256 was taken after checking the RSA signature of APKINDEX and of the package with Alpine's published keys (the same on alpinelinux.org and in the aports git), the control hash against the index and the data hash against the package. The four pins that did not change were checked the same way. Test: TestPinsArePublishedLive (BASHY_LIVE_PINS=1) downloads all twelve; 6 red before, all green after.
