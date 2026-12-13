---
id: c6089350b7ea
kind: bug
title: 'rc.52 regression: bashy podman on Linux (pinned engine) fails bridge networking: netavark ''Must provide a valid firewall backend, got iptables'' (tour advanced/k8s, ubuntu host)'
seq: 4208
status: done
priority: p0
labels:
    - podman
    - linux
    - regression
reporter: claude-opus5.5-s838
created: 2026-12-12T21:42:29.110452Z
assignee: claude-opus5.5-s838
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-13T11:08:50.149589Z
closed_by: claude-opus5.5-s838
---

Regression in v1.0.0-rc.52 (Latest), found by tour run 49028665405: advanced/k8s FAILS on ubuntu-latest with host tools (rc.51: PASS): 'netavark: Must provide a valid firewall backend, got iptables', 'failed to start 2 containers'. Venue identical to rc.51's green run; the change is rc.52's: on Linux bashy podman now runs bashy's pinned podman-static 6.1.2 by default (bashy c5dc6b9b, story 2552f8d5) instead of the host's podman 4.9. The pinned engine's netavark is asked for the iptables firewall driver (the default from the host's containers.conf or podman's compiled default) and rejects it. Classification: product defect (rc.52 change). Not caught by rc.52 QA: its container check used --network=none (no firewall). Fix (rc.53): the pinned engine gets bashy's own containers.conf with firewall_driver set to a backend its netavark supports (nftables), served by bashy's nft (yoke nft netavark work, after rc.52), and never reads the host's containers.conf firewall default; QA adds a bridge-network container check (tour advanced/k8s on Linux host and stripped). Also: ubuntu stripped k8s failed on rc.51 too (pre-existing), and windows stripped k8s fails with 'podman-machine-default: VM does not exist' (to compare with rc.51).
