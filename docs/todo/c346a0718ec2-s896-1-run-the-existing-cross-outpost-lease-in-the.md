---
id: c346a0718ec2
kind: test
title: 'S896.1: run the existing cross-outpost lease in the startup setups (one owner two outposts; a small team in one circle) on the sandbox harness; step table and count of hand steps'
seq: 4557
status: done
priority: p1
labels:
    - remote-worker
reporter: owner
created: 2026-12-15T20:12:40.000453Z
assignee: pool-4xpacbg6aspi5pho
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
closed: 2026-12-16T06:36:41.656195Z
closed_by: claude-fable5.2
---

Spec: docs/plan-remote-agent-worker.md, story S1. Existing design: docs/design-fleet-dispatch.md, section 'Sprint 872: leases across outposts in a circle'. Existing test: TestGatewayAgentRendezvousCircle.

## S896.1 results, 2026-12-15

The authorized recovery run exited 0. Two top-level tests and four subtests passed with zero skips. Setup A reproduced the expected refusal. Only setup B completed the lease journey.

| Step | A | B | Evidence to record from pkg/weave/circle_e2e_test.go |
| --- | --- | --- | --- |
| Pairing and admission | Refused before transport | Passed | 123–146, 189–218, separate homes, profiles, invitation, acceptance, key and policy |
| Refusal outside admitted audience | Blocked | Passed for wrong-circle grant only | 147–158, 222–225, grant points to a different circle before admission. No separate uninvited identity is tested |
| Capacity offer | Blocked | Passed | 226–229, binding terms and quota headroom |
| Request and approval | Blocked | Passed | 94–114, 230–258, 286–290, rule and per-request approval, negative controls and no unauthorized clone |
| Worker and branch | Blocked | Passed | 85–93, 291–297, fixture commit in a clone and content on assigned local branch |
| Review and release | Blocked | Passed | 298–306, simulated review, acceptance and capacity restored |
| Standing records | Blocked | Passed | 307–316, verify both signatures and match the lease |
| Distinct uninvited requester | Blocked | Untested | Separate coverage gap 2f273311f3f6 |

A. TestS896Links changed the peer profile to equal the local profile while keeping host IDs distinct. The private link was refused with “invalid pool link or reused key” and the distinct-profile control passed. This is a prerequisite refusal for one profile on two outposts (ca1b694ea041). It does not test account ownership across separate profiles. No downstream step was exercised. Zero human actions through the refusal. The probe supplied the private file and synthetic key.

B. TestGatewayAgentRendezvousCircle completed in 0.52 seconds. The two synthetic owners used separate processes and a loopback relay. An offer returned the configured terms and headroom. Missing rule, changed terms, sharing disabled, privileged brief and explicit denial were tested before any authorized clone. The approved worker wrote a file and pushed to the local fixture repository. The test inspected the branch content, simulated reviewer acceptance, verified both signed records against the ticket and confirmed capacity returned. This does not demonstrate a real vendor serving Linux.

B hand steps observed during the journey were zero. The fixture automated both user decisions and setup. It supplied two accounts, two host pairings, two profiles, one invitation and acceptance, a simulated grant, contact sync, a temporary repository, one generated pair key and two private link files, one hosting rule, pool settings and a fake worker. The approval loop supplied the deny and allow outcomes. Review and acceptance were scripted. These counts do not estimate how much manual work real onboarding requires.

The preflight retry and dependency prefetch were gate operations outside both journeys. Transfer staging and both temporary gate directories were removed and the lane released before cutoff. No production code changes, remote vendor launches or live account use.

### Recovery output

```text
=== RUN   TestGatewayAgentRendezvousCircle
alpha	Alpha
--- PASS: TestGatewayAgentRendezvousCircle (0.52s)
=== RUN   TestS896Links
=== RUN   TestS896Links/distinct
    s896_probe_test.go:41: distinct <nil>
=== RUN   TestS896Links/same-profile
    s896_probe_test.go:41: same-profile invalid pool link or reused key
=== RUN   TestS896Links/short-key
    s896_probe_test.go:41: short-key circle requires a private 32-byte pairing key
=== RUN   TestS896Links/public
    s896_probe_test.go:41: public pool circles.json must be private (0600)
--- PASS: TestS896Links (0.00s)
    --- PASS: TestS896Links/distinct (0.00s)
    --- PASS: TestS896Links/same-profile (0.00s)
    --- PASS: TestS896Links/short-key (0.00s)
    --- PASS: TestS896Links/public (0.00s)
PASS
ok  	github.com/qiangli/yoke/pkg/weave	0.547s
```

## Gate evidence, 2026-12-15

An isolated Linux amd64 WSL gate lane ran under UID 0 with synthetic identities, a temporary home, private scratch, Go 1.27.4, Git and a foreground gate-lane.sh run. The venue script matched the repository SHA-256 and its check passed. No vendor service or real dispatch was part of this test. The original shell-quoting preflight was stopped and released before direct WSL preflight. No dev-box tests.

The scoped workspace came from git archives of the following revisions. Both transfers matched SHA-256 08174c305f001e59ae44d0811db648013074faab99ab6e2ae0c83444ace25c5a. The workspace retained the relevant local module replacements, omitting unrelated top-level applications. The nested Podman test and vendor trees and Ollama docs and integration trees were excluded. The source under test was unchanged.

```text
yoke a0bc7f200c45fcfadfa4e765103ece1400239594
coreutils 3fa704f4af456570c1fbe9145197e085396a426a
bash 891ac1150d2235f5cd4748fe783a20a282fab1bc
bonsai 32d78887eb27b865b39cb9c0c08c005e0b9eeb3a
gfy aab4f6fad5be851ef36c510ce3c2ee0b775a7fee
gotreesitter 5522e72a297d335dc0becd0cee54a56a4acbaed6
readline 6ed12265d8ddfe34264b9426c2ea9584bd52642b
yamux 2fc3d8a5d2f26b0e28ae6aace2fd126a4a2963dd
yoke/external/ollama/src b0d0bbba93ab6382b0a75b1bbba1653cea9cbb1f
yoke/external/podman/src fa029d9c82fb2990695800199f9f76ed610d4734
```

The existing circle_e2e_test.go matched SHA-256 2448cba4e57e207b3b67da15ce2f8c2fcba10252a6ba21fb413808b1aa1714dc. The test-only overlay contained TestS896Links from the S2 evidence, SHA-256 53769bb18a11d3862c271c68c44abf6fa10066b4f50057758a3660e54802fd1b.

The initial offline attempt failed during package setup. The cached module graph lacked github.com/cloudwego/base64x@v0.1.5 required by github.com/bytedance/sonic@v1.14.0. Neither test started. After release and reauthorization, the same snapshot was staged again with an isolated module cache. Prefetch via go list -deps -test -mod=readonly succeeded with a local cache and the public Go module proxy, normal checksum verification, private namespaces local and direct VCS disabled. The single recovery test used GOPROXY=off, GOMAXPROCS=2 and go test -mod=readonly -p=2 -count=1 -v -timeout=90s ./pkg/weave with the overlay and exact selectors for TestS896Links and TestGatewayAgentRendezvousCircle.

Distinct non-member refusal remains untested, tracked as 2f273311f3f6. Changing the grant on an already invited identity and disabling sharing are different checks.
