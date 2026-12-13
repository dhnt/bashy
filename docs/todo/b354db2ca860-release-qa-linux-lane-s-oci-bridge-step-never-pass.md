---
id: b354db2ca860
kind: bug
title: 'release-qa Linux lane''s OCI bridge step never passes: it builds the FROM-scratch image with BASHY_SCRATCH_BIN=$bin (the installed main bashy), but the main linux-amd64 binary is dynamically linked (rc.52/54/56); only the bashy-scratch-linux-amd64 asset is static, so the container fails ''exec /bashy: No such file or directory''. Use the scratch asset (bashy self image already fetches it) in the lane. rc.54 substituted a busybox check; rc.56 lists it not_run.'
seq: 4336
status: todo
priority: p1
created: 2026-12-13T19:46:34.090291Z
---
