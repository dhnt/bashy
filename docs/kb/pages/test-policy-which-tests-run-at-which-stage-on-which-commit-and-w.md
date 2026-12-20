---
id: 01a2933c-5703-7825-ba6e-f81531a3a406
seq: 53
form: page
type: decision
title: 'Test policy: which tests run at which stage, on which commit, and when to reuse evidence'
description: The owner's rules for how much testing a coding session, a story, a sprint, an epic and a release each get, the gate loop rules for reruns, time budgets and the checks to do before spending a full run; WHEN you decide whether to run a suite, a gate or an e2e, plan a story's acceptance, a run takes too long, or you are tempted to do a "final confirmation" run.
tags:
    - testing
    - gates
    - e2e
    - evidence
    - policy
    - time-budget
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Test policy: what runs when

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## By stage

- **Implementation session.** Coding plus the targeted unit tests the change needs. Never launch full suites, the Bash gate or remote host gates as a "closing gate"; QA is a separate pass run once after other agents' changes land (owner, 2026-11-08). Verify merged work with targeted `GOWORK=off go test` on the touched packages and record "full gate not run, deferred to QA".
- **Story.** Closes on build plus fast unit tests.
- **Integration run.** ONE run (the 86/86 Bash gate, 3-OS e2e, full suites, browser e2e, LLM-judged checks) is scheduled per epic or epic milestone. Not per story, per batch or at sprint end (owner, 2026-11-21). Long gates in the middle of a sprint cost hours and tokens for the same assurance.
  - `bashy/.bashy/gate` is build-only. `.bashy/gate.final` holds the integration suites.
  - Record each skipped check as "deferred to final gate".
  - Root cause first still applies to anything red in the final run.
- **Full e2e.** Runs only on the gate host and only once all features of the effort are complete. Writing scenarios during stories is fine (operator, 2026-11-09).
- **Release sprint.** Workers build and run targeted unit tests only. ONE full run at the candidate gate at sprint close; fix until clean (owner, 2026-11-22).

## Long suites run on the integrated main

Unit and targeted tests may run on a story branch. E2E and long suites run only on the locally integrated main (operator, 2026-11-23). A long-suite result is tied to exact commits, and any later rebase or merge invalidates it.

1. Branch: the worker's unit tests.
2. Integrate locally. Rebase by default; merge when the worker's exact commits must survive.
3. Run the long suites on that candidate. Use a temporary branch only to reach the gate host.
4. Push main fast-forward on green. If main moved, integrate again and rerun only what the moved commits can affect.
5. Bump the umbrella pins after the push.

## No redundant runs

- Before any run, name the input change it checks. With no changed input on that path, reuse the passing evidence and record it as reuse (owner, 2026-12-10).
- No "final" or "confirmation" reruns on published bytes. Rerun only the leg an input change touches.
- Candidate evidence stays valid while `scripts/cert-identity-check.sh <candidate-manifest.json> HEAD` prints SAME.
- Starter gate: run only the rows that exercise the change with `STARTER_GATE_ONLY=ROW`, about 2 to 3 minutes each. The full lane (15 rows plus judges, 25 to 30 minutes) is batched after all stories and defects are closed, possibly across sprints. Say on the card which rows ran and which evidence was reused (owner, 2026-12-18).
- Do not rerun S7 validation or the licensed POSIX gate until the owner approves. Land every pending change and freeze first; each run binds to one commit and costs hours (owner, 2026-12-08).

## Gate loop rules

From `docs/plan-sprint-692-release-thin-bashy.md` (operator, 2026-11-22). One red once cost about an hour: three serial reruns at 45 to 50 minutes.

1. After `dag build`, run dag test, the sealed Bash gate, dispatch e2e per OS and the shaping smoke in parallel.
2. Rerun only the legs a fix touched:
   - the Bash gate only on an engine-input change (bash, bashsharp, sh, coreutils);
   - dispatch e2e only on an adapter-path change;
   - a test-only fix reruns dag test alone;
   - the evidence doc names which run covers which leg.
3. Use the warm cache volume for intermediate reruns. Use a fresh one only for the final evidence run.
4. The gate worker fixes TEST-class and VENUE-class reds in place after recording root cause and class. PRODUCT-class reds get their own story. The sealed Bash gate is never edited this way.
5. Use `go test -timeout 30m` so every failing name shows in the first run.
6. One shared warm Go module cache volume per host. Toolchains and images are pulled once by digest. Downloading the same bytes twice is a defect.
7. One GitHub run per release, and it must not be able to fail. See the release page.

## Time budgets

- An e2e must finish in a few minutes and fail if it goes over budget (owner, 2026-11-25). A slow harness is a defect to file, not a cost to schedule around.
  - Expose every interval a test waits on as an environment or config knob. The production default stays; the e2e sets about 1 to 2 s with short deadlines.
  - Replace external services with fakes, for example a loopback mail fake.
  - Keep a production-cadence check only when the cadence itself is under test.
  - No extra confirmation runs beyond the acceptance.
  - Do not interrupt a run already in flight.
- Every test command gets an explicit timeout in minutes, sized to its measured time plus a margin. Every wait loop gets a deadline:
  - `go test -timeout`, ssh `--timeout`, unit `TimeoutStopSec`;
  - `timeout 20m bash -c 'until CHECK; do sleep N; done'`;
  - a CHECK that can fail for a non-test reason must not spin forever.
- Before saying nothing is running, list and stop your own background tasks.
- A Go build longer than 5 minutes needs a recorded reason (operator, 2026-11-17). Time every build.
- Before launching a gate, estimate its wall time. If it exceeds the fix time or a few minutes, parallelise or cut it first. Verification time multiplies across every fix.
- A gate run on the gate host takes about 2 to 4.5 minutes end to end, so the gate itself is the cheapest faithful check. Local emulations of the image cost more than they saved.

## Check the pieces before a full run

Before a roll, dist or gate run (a full run costs minutes and shows only the first failure):

1. Unit-test the changed script or function with fake inputs and temp directories.
2. Run each command and flag the step uses inside the target image in keep-going mode, listing all failures at once.
3. Statically check command and flag use against bashy's atlas.

## Sharing work and fake accounts

- Sandbox e2e with fake accounts is the acceptance for sharing work: `bashy dag test-group-shaping-e2e` and bashy `tests/taas-e2e`, green twice on the gate host.
- E2E for sharing must use several fake accounts, including a satellite owner that differs from the host owner. One account does not own every satellite and outpost, and such configurations are valid. Verify existing configuration before changing it, and clean up per owner.

## Real-agent lanes

- Classify a failure first: product, spec, agent below band, or venue. Only a venue failure (vendor outage, quota) is waivable, by a named person, on the record.
- Handle nondeterminism with the agent-bench rule: the worst of K runs against a pass line.
- Every result row carries harness, model, band, versions and step times.

## Applets

- Applets live in yoke `cmds/<name>`. An applet flag fix ships with a test per flag against the real tool's documented behaviour.
- A schema migration that drops columns must convert the data first, with a test. A shipped migration once dropped share-audience columns unconverted, and an empty rule then meant "all mutual members".
