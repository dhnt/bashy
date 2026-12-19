---
id: ea29322b720b
kind: task
title: 'bashy oci run fails on the gate host WSL: installed dev build has no release commit for optional/podman/podman.bsh'
seq: 572
status: todo
priority: p3
created: 2026-12-19T18:05:37.61782Z
---

Found during Sprint 937 (S937.1) on the gate host's WSL Ubuntu lane. Command: bashy oci run --rm --name lane3-s937-probe --cpus 2 --memory 2g localhost/bashy-build:v1.0.0-rc.52-go1.27.5 sh -c '...'. Exact diagnostic: 'bashy: cannot use this release's source for optional/podman/podman.bsh: src: no release commit known (development build without VCS stamp; set $BASHY_SRC_COMMIT to fetch)'. The installed bashy there reports 'version 5.3.0(1)-bashy' with no rc stamp. Effect: lane rule 'containers only via bashy oci' cannot be followed; the supervisor ruled direct rootful podman acceptable for 937 (non-root workload). Fix candidates: install a stamped release bashy on the lane host, or let bashy oci fall back to the host podman with a hint. Error lacks a fix command an agent can run as written (BASHY_SRC_COMMIT value unknown).
