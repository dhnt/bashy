---
id: 0329dc30469d
kind: bug
title: 'cloudbox e2e gateway-mvp: harness times out waiting for sat-blue to report its host index (win2), pre-existing'
seq: 4034
status: ready
priority: p1
labels:
    - e2e
    - cloudbox
    - satellite
created: 2026-12-10T21:37:41.668953Z
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:31:54.880123Z
prepared_digest: sha256:95c07b190d525a1b836ecb81e5e86820c49f544062b9b61a95932e1618fae0dd
---

Found by the Sprint 832 hosted release train (2026-12-10, gate host). E2E_SCENARIO=gateway-mvp fails in fleet.wait_host_index (the fleet harness wait step, 660 s): '[e2e] FAIL harness (timed out waiting for sat-blue reports its host index (win2))', after all earlier checks pass. Reproduced 3x on the hosted candidate; control runs fail identically on the live hosted release and with bashy/yoke/coreutils/outpost siblings at the rc.49 pins (92fb232f/131464e7/2daaaa06/c52662e8), so neither the cloudbox train nor bashy rc.50 caused it. Last recorded green: an earlier hosted release (254 checks); the release after it failed later (V12 solo approve, todo ffa9966f). Root cause not yet identified: next, find when the satellite full sync stopped reporting the win2 attachment (satellite host index path, the e2e fleet decl for win2, or the venue's Windows peer), bisect from that last green hosted release, classify product/test/environment.

Sprint 899, 2026-12-16 (gate host, cloudbox 6d0afb32, bashy 735d0ad1, outpost 2ae60520, yoke 7902bfe5): the same failure again. 15 checks passed, then the wait timed out.

New lead: outpost win2 attached to sat-blue at 03:19:10Z (POST /api/v1/hosts/attach 201). That was 3 s after sat-blue's start-up full sync to the master (03:19:04Z and 03:19:07Z). The 5-minute syncs at 03:24:07Z and 03:29:07Z both returned 200 but never added win2 to the master's host index. sat-blue logged at 03:19:08Z: "authz pull: member projection not applied: owner not yet applied by a full sync".

Hypothesis to test: either the periodic sync does not carry new attachments, or the attach races the first full sync. Logs: gate host /root/e2e-multisat/runs/gateway-mvp/out/run/logs.

ROOT CAUSE (Sprint 899 read-only investigation, 2026-12-16; failed evidence preserved on the gate host at /root/s899-e2e/gateway-mvp-fail-20261216T0318Z.tgz, sha256 f7e785d7...): a TEST DEFECT in the e2e fleet harness, exposed by intended product hardening. The earlier sync lead above is ruled out.

- The wait predicate fleet.wait_host_index polls host_rows(owner), which is GET /api/hosts with a scoped bearer (hosts:read) minted per call. All 66 polls between 03:19:40Z and 03:30:32Z returned 403. The master log says: "refusing scoped token as an account session ... use a scoped API route" (hub/internal/api/auth.go:71).
- host_rows (script/e2e_fleet/fleet.py:282) returns [] on any non-200 response. A 403 therefore looked like "not indexed yet", and the run ended as a 660 s timeout instead of an auth failure.
- The refusal arrived in cloudbox db8d58a4 (2026-12-09, "Harden scoped authentication and host removal"). That commit is in v0.18.102 and v0.18.103 but not in v0.18.100 or v0.18.95, which matches the last green run before v0.18.103. It moved several callers to scoped routes; this harness read was not among them.
- The product path works. Report generation (BuildHostReport) sends every host. Ingestion (ReplaceHostIndex) stored win2 with owner operator@example.test and pairing_generation 1, matching the master's satellite_assignments row (state attached, attach_generation 1). The satellite is enabled with its key active. ListIndexedHosts and indexedPairingCurrent accept that row. The index row's reported_at is 03:29:07Z (it is replaced on every sync).
- Fix belongs in the harness (not done; no changes authorized): read the host list the way the hardened product expects, with the owner's account session (dev-mint-cookie) or a scoped route that lists satellite-indexed hosts, and make host_rows fail loudly on non-200. Check other fleet.py wire() calls against account-only routes the same way. Classification: test defect. Product behavior is intended.

Follow-up, after deploy (steward MB19401). cloudbox script/e2e_fleet/journeys.py:79, in the newcomer journey, still expects a scoped bearer to read GET /api/satellites with status 200. That route is account-session only since db8d58a4, so this check is red by design. The independent review of the a809acc2 fix found it, outside that diff, and it was left unedited. Tracked as [[d9201114]].

Fix state for this todo: harness fix a809acc2 (branch s899-harness-0329dc30, independent GLM review PASS). With it, the 2026-12-16T04:07Z gateway-mvp run passed wait_host_index. Merges to dev after the hub deploy.
