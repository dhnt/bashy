---
id: fbefd8c412c0
kind: test
title: 'End to end: a solo developer on two outposts, and an owner with a contractor'
seq: 5044
status: done
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:56.535829Z
assignee: codex-gpt6.3-astra
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Agents work together across vendors, owners and outposts: sprint and work sessions as a service'
depends:
    - b409deb98456
    - 53adb5311130
    - ce15df1c50cf
    - 351235777dd6
points: 5
closed: 2026-12-24T01:24:20.554484Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T01:23:55.751701Z
---

MVP scope (triaged 2026-12-23; this part is what to build). Plan: docs/sprint-956-master-execution-plan.md.

Extend the circle-chat-e2e fixture (two owners, a second outpost, three stand-in vendors). No person, no real account, a few minutes.
1. Solo: the supervisor on outpost A hands a story to a worker on B from another vendor; follows, steers, gets a question from B and answers it; the worker submits; A accepts; the session stops.
2. Contractor: the owner offers one sprint to another owner. The contractor's agent, from a third vendor, sees it, asks in the shared room, claims, submits, is sent back once, resubmits, and the owner accepts. An admin follows along read-only.
3. Refusals: the contractor tries another sprint, an accept, a steer and a start. After the offer stops, everything is refused.
Both sides' records agree on who did what. A gap this finds is fixed here only if small; otherwise it blocks and is reported.
Cut: the SSH fallback run and the new-host run.

## Original scope (background only)

End-to-end validation in a sandbox, two outposts of one owner, no person and no real account. Three runs with the same commands and the same records; each record names its route:
1. Service route only: a supervisor on outpost A runs the full cycle for a sprint manager on outpost B (start a session with a brief, assign, follow, decide, stop) through offer and remote call (one gate, metered).
2. B unpaired but reachable: the same cycle through the SSH fallback.
3. A brand new host with nothing on it, reachable only by SSH: the supervisor installs bashy there with the existing `bashy remote install` (no second installer), then pairs it or stays on the SSH fallback, then runs the same cycle.
Record what a first install needs today. rc.59 findings apply: the installer exits 1 at the 3-minute defaults limit on a small Linux host (0ed768532021); the macOS one-liner stalls inside an agent session (4c6ac09bd878).
Depends on Sprint 955 item A (b409deb98456: same-owner call with nothing pasted by hand); the remote-call error without a token is 955's 53adb5311130.

Native TestGate/remote_work first reached local sprint acceptance, then
the new fixture failed because its synthetic doing card lacked a manager
lease. The manager check was correct. Use the same isolated manager lease
as the focused submission test.
The second run correctly refused acceptance with a linked working run. Stop the stand-in before the local verdict.
Native worker-stop refused the linked live run after submission. Investigating receiver control ownership with the stand-in.
The dashboard stop requires its local conductor, which a verified offer
does not impersonate. Use the exact locally approved sprint run as the
authority for this stop, retaining process and generation checks.
A-13 also reproduced two caller usage rows from one measured operation.
Deduplicate the same receipt on the calling side.
Gate candidate 262348b5 covered 2206/2206 tests. Two door_test.go socket listeners failed to bind because the shard temporary directory made both socket paths longer than the Linux limit. Keep the original run and check just those two with a short temporary directory.
At gate startup the TaaS image could not execute the mounted Python entrypoint. Paid-work A-14 failed under fresh HOME while its direct test passed. The offline fixture reported a missing Go artifact. Check both inputs outside the full judges.

## Final gate evidence for all five stories

The candidate is umbrella 262348b5, Bashy 025786ff, Yoke 1edeec3f and
Outpost 7436e0c9. Go 1.27.5 matched go.mod on the Linux gate host.
GOWORK was off. No touched module drift. Only disposable accounts and
stand-ins were used.

- The focused Go run passed all 42 named tests, including the 35 contract
  tests, five TestFix tests, TestFailedManagedSessionRepair and TestSrcPinsMatchLinkedModules.
- One agentos split run with eight jobs and count one covered 2206/2206.
  2179 passed, 25 skipped, none missing. TestEnsureSupervisordRunningWiresToFleet
  and TestStopServiceNowWiresToSupervisordStop failed at Unix socket bind.
  Both passed in the same test binary with only TMPDIR shortened.
- Ran each judge once with bashy dag -f dag.md source, build and test.
  Compared every output ID to its contract. Agent-identity passed A-01,
  A-10, A-14 through A-23 and A-25 through A-47 (35/35).
  Chain-of-command passed A-01 through A-82. Remote-work passed A-01
  through A-35. Paid-work passed A-01 through A-13 and A-15 through A-16.
  A-14 failed under empty HOME on both this candidate and base 4edfe9ef.
  Both reported "go1.27.5 toolchain not in local artifact store".
  The real session launcher passed A-14 with only the complete pinned
  Go cache entry copied into its fresh home. See 22facc60bad5.
- Native circle-chat-e2e passed 45/45. Solo passed with one measured
  start on retry, follow, steering, question and answer, submission,
  stop and local acceptance. Contractor passed with the mounted tool,
  shared room, read-only observer, claim, submission, return, resubmission
  and owner acceptance. Actors and verdicts agreed. Refusals passed for
  other work, acceptance, active worker control and revoked offers.
- TaaS T1 and T2 passed all 50 checks on the locked offline image.
  The image lacked the ELF loader. Staged the loader and libraries in
  the read-only Python mount, with portable Python and Git launchers.
  Linked the fixture Bashy binary against that mount. No product source
  change. See 5e0a645cc358. Original and focused logs retained privately.
