---
id: db8299048e22
kind: task
title: 'Air-gapped image: 43 verbs that worked offline at rc.52 cannot run in the FROM-scratch image built from main, because main serves them as source-built adapters and the image has no source checkout, Go toolchain or network (''adapter yoke/NAME cannot be built ... Run bashy src fetch bashy'', exit 127). Owner 12-13: these are critical for a useful air-gapped image; fix, do not re-baseline docs/airgap-image.md. Verbs (30, fail to run): account acp adapt adapter capability fleet gate handoff herald infra invoke judge llm mod pair paired-host reproduce resource resources resume satellite schedule sdlc secret secrets sota stats token tokens weave. Verbs (13, now ''not usable offline'' with the same adapter failure): ask chat coach delegate foreman meet mirror otel peer sphere supervise tessaro web. Also offline-broken and new since the doc: contacts desktop director files group journey member offer profile share suite superadmin; rows gone: apps, coreutils foreman. Acceptance: the image carries what these verbs need (built adapters or equivalent) with no download at run time; scripts/airgap-container-smoke.sh measures them as works under --network=none; the per-merge contained gate is green on the gate host with docs/airgap-image.md matching the measured table. Evidence: gate host run on bashy 8c70b6c2, 12-13, rows=442 works=309 present=73 offline-by-design=59 fail=0; full measured diff kept on the gate host at /srv/airgap-image.diff. Until this lands the contained gate stays red at its last check, which blocks 2552f8d5 (Sprint 227) and the merge-gate service 31ead851 (Sprint 850)'
seq: 4286
status: done
priority: p0
created: 2026-12-13T12:57:36.844077Z
assignee: codex-e7fdbc75
sprint: 850
sprint_id: b3097b4a-b0a6-59e5-ba79-c963a92a0639
sprint_title: 'The Independence Day: dhnt/bashy as a closed system that builds itself and creates and shapes apps with no external tool, package, module or source'
closed: 2026-12-14T21:37:43.921993Z
closed_by: claude-fable5.2
---

Root cause (12-13, S849 G3 fork): one cause for all 43 (+11 new) rows. The doc table was last generated 11-18 (4581ef30), when these verbs ran in-process (e.g. weave = runWeaveDispatch). Between 11-18 and rc.52 they moved to source-built Go adapters (bashy/yoke/<verb>/main.go, module github.com/qiangli/bashy/yoke, 64 mains; the binary carries only the .bsh wrapper) that build on first use into $BASHY_ADAPTER_CACHE. The FROM-scratch image (bashy self image: /bashy + /tmp + /etc) has no source tree, no Go toolchain and no network, so every one exits 127 'adapter yoke/NAME cannot be built'. Not PATH-gated builtins, not missing scripts. So 'worked at rc.52' is the 11-18 measurement; rc.52's own image already had the gap. Fix options (owner decision, size trade-off): (a) self image bakes prebuilt adapters at /opt/bashy/adapters + ENV BASHY_ADAPTER_CACHE (measured: stripped linux/amd64 adapter binaries are 12-90 MB each; 17 of 64 = 1.1 GB, so all 64 ~ 3-4 GB: an image far past 'FROM-scratch'); (b) one multicall adapter binary for the offline-relevant verbs (shared deps once; est. 100-150 MB) baked into the image; (c) compile those verbs in-process into the bashy_scratch profile (reverses the migration for the scratch build only); (d) owner reclassifies the source-built adapters as offline-by-design in the doc (owner-approved doc row change, not a re-baseline). Recommendation: (b), scoped to the 30 non-by-design verbs. Needs owner go: costly/risky per CLAUDE.md.

Sprint 850 verification on fdeb555d. Product defect in scratch packaging. cf30cb54 moved weave to the on-demand adapter before rc.52 (confirmed by ancestry and the cache/build branch in the tagged wrapper). The November table predates that change. ec3819e1 later measured missing adapters as optional, which masks the failure. Require successful offline probes for the listed verbs including new entries.

Contained preflight on a8f8e7f1 failed the source cleanliness check. Pin update 9a0eb8a2 omitted four nested yoke module checksums (core, llmgw, oci, provider) in tools/releaseeligibility. The warm step writes them to go.sum. This is a dependency metadata defect. Verify repeated downloads leave the tree unchanged.

Bashy 55601b8c, gate host linux/amd64. All 55 named verbs passed --help under --network=none --read-only --cap-drop=ALL. Product overlay, standalone adapter and release eligibility tests passed. Contained dist preflight, sealed build/vet/tests and smoke passed. Measured rows=446 works=368 present=6 offline-by-design=46 optional=25 fail=0. Document matches the measurement.

Review measurement on the gate host, linux/amd64. Both revisions used dag build-bashy-scratch and self image. Bytes from stat on the executable and podman image inspect .Size on the local FROM-scratch image.

| Revision | Scratch binary bytes | Image bytes |
| --- | ---: | ---: |
| cbb82e87 (parent) | 246007895 | 246019086 |
| a8f8e7f1 | 246290967 | 246302222 |
| Increase | 283072 | 283136 |
