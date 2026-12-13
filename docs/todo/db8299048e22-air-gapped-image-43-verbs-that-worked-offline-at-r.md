---
id: db8299048e22
kind: task
title: 'Air-gapped image: 43 verbs that worked offline at rc.52 cannot run in the FROM-scratch image built from main, because main serves them as source-built adapters and the image has no source checkout, Go toolchain or network (''adapter yoke/NAME cannot be built ... Run bashy src fetch bashy'', exit 127). Owner 12-13: these are critical for a useful air-gapped image; fix, do not re-baseline docs/airgap-image.md. Verbs (30, fail to run): account acp adapt adapter capability fleet gate handoff herald infra invoke judge llm mod pair paired-host reproduce resource resources resume satellite schedule sdlc secret secrets sota stats token tokens weave. Verbs (13, now ''not usable offline'' with the same adapter failure): ask chat coach delegate foreman meet mirror otel peer sphere supervise tessaro web. Also offline-broken and new since the doc: contacts desktop director files group journey member offer profile share suite superadmin; rows gone: apps, coreutils foreman. Acceptance: the image carries what these verbs need (built adapters or equivalent) with no download at run time; scripts/airgap-container-smoke.sh measures them as works under --network=none; the per-merge contained gate is green on the gate host with docs/airgap-image.md matching the measured table. Evidence: gate host run on bashy 8c70b6c2, 12-13, rows=442 works=309 present=73 offline-by-design=59 fail=0; full measured diff kept on the gate host at /srv/airgap-image.diff. Until this lands the contained gate stays red at its last check, which blocks 2552f8d5 (Sprint 227) and the merge-gate service 31ead851 (Sprint 850)'
seq: 4286
status: todo
priority: p1
created: 2026-12-13T12:57:36.844077Z
---
