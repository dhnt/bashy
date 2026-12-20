---
id: 01a2933c-5c87-777a-8034-6f43d18c4e70
seq: 63
form: page
type: decision
title: 'Owner rules: testing and acceptance policy (no human tests, sandbox e2e, time boxes)'
description: What counts as acceptance for a sprint, why no test may wait for a person, the order and size of test runs, and how contract assertions are judged. WHEN writing acceptance criteria, closing a sprint, planning e2e or UAT, deciding which tests to run, or accepting a shapeware lift; keywords acceptance, e2e, sandbox, fake accounts, UAT, time box, regression, CONTRACT assertions, real-agent lane.
tags:
    - testing
    - acceptance
    - e2e
    - uat
    - sandbox
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
---

# Owner rules: testing and acceptance policy

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states that sprints are built to run unattended and that
verification must be proportionate. This page keeps the concrete policy.

## What acceptance is

- Sprint acceptance is unit tests plus one sandbox end-to-end run with fake accounts on
  the gate host (owner, 2026-11-24, reaffirmed 2026-12-02). Why: shaping lets an owner
  fix what a test misses.
- A sprint closes when its stories are complete and their automated e2e tests pass.
  Acceptance never needs a person or another sprint (owner, 2026-12-16). Why: sprints
  lingered open on person checks.
- The order is: design, build, automated e2e, deploy, then use and redo by shaping. A
  person's use is never a gate.
- Acceptance happens in the field after e2e with fake users. The tester is an agent
  (owner, 2026-11-25).

## No human tests

- No human user acceptance tests. A story that needs a human to test is closed wontfix
  and replaced by an automated e2e.
- Never write "operator verifies". Never report "real test pending".
- The owner's go for a release is a decision, not a test.
- Agent-run journeys and executable UAT stay.
- No test may need a live human. Human-QA checks become sandbox e2e with a fake owner
  or member doing the same journey, refusals and undo included, verified headless
  through the bashy CLI (owner, 2026-12-03). A step that cannot be done headless is a
  CLI gap to report.
- A manual step in a test is a product gap to file.
- Any question that would go to a person goes through the approval path (`bashy ask`,
  the chain), never a terminal prompt. Then an agent in the chain answers it in a test
  with fake values (owner, 2026-12-04).
- Do not propose real-account or real-credential verification as part of a sprint unless
  the owner asks.
- Person checks are rows in the one standing UAT sprint. Agents prepare them and never
  mark them passed. UAT is minimal "unless absolutely necessary".

## Live and real-account tests

- Real-account and human-in-the-loop tests happen only after go-live. Their findings
  return as defects (owner, 2026-12-07).
- Do not spend sprint time staging hypothetical scenarios or live rehearsals.
- A sprint's close never waits on a live-human check. The live check is a release-train
  item.

## Which tests, in which order

- Agents test only their own code (unit) plus integration tests of the code they touch.
  Full e2e runs once, after all features and defects are closed, batched over sprints if
  needed (owner, 2026-12-18).
- Run localized or unit tests of scripts and changes before any full end-to-end run
  (owner, 2026-12-12).
- Fast tests first (owner, 2026-11-12): in-process integration tests, then only the
  affected e2e scenarios in parallel, and the full suite only before a release.
- Run the e2e gate before any hosted or bashy release. Never "fix" BLOCKED baseline
  items inside a release (2026-11-19).

## Time boxes

- Every test run is time-boxed in minutes. A long run is a reason to find out why, not
  to wait (owner, 2026-12-18).
- When a run exceeds its box: stop, record why, and file a todo to cut it before running
  again.
- A verification run must not take longer than the fix it checks. A slow gate is a
  harness defect (owner, 2026-11-28).
- When sibling lanes finish, check the laggard's live state at once. Do not wait out the
  timeout (owner, 2026-12-13).

## When acceptance keeps finding defects

- Fix only serious blockers in the sprint. File the rest as one follow-up todo
  (owner, 2026-12-03). Why: chasing every defect never converges.
- A blocker makes the sprint's own acceptance statement false:
  - the core journey is broken;
  - a safety assertion fails;
  - data or a credential leaks;
  - the installed build cannot run the feature.

## Assertions

- Bug-fix assertion rule (owner, 2026-11-26): the assertion fails on the old reference
  and passes on the fixed one.
- A certification-relevant fix must not regress the certified baseline. Compare by test
  identity with the baseline. Any new non-pass means stop and find the root cause
  (owner, 2026-11-24).
- Accepting a shapeware lift means reading every `CONTRACT.md` assertion's command and
  expected output (2026-11-27). Why: a refusal-only contract once passed certification
  and mutation checks while shaping nothing.
  - Each `verified` feature needs an assertion on its success path.
  - The judged output is the command's own output. No `> file && cat` or `jq` wrappers.
    They let mutants survive.
  - Search for one fixture app name repeated across all assertions.

## Real-agent lanes and fakes

- Real-agent lanes gate a release (owner, 2026-12-04): real vendor agents at or above a
  minimum band must pass from the public shapeware specs.
- Vendor agents are never replayed or pointed at a fake model.
- E2e uses genie with controlled or replayed responses. That tests the workflow, not
  the agent.
- Never build production behaviour inside a showcase or a test harness.
- Metered models are allowed at a minimum. Sandbox and fake-account e2e is preferred
  (owner, 2026-12-07).
- A cross-vendor claim needs seats on different vendors. A pass with one vendor's stub
  in every seat does not show it (owner, 2026-12-10).

## Fleet e2e scenarios

- Every slice is: the focus account, a superadmin, and only the accounts the journey
  needs (owner, 2026-11-14).
- Counts appear on every page header and are asserted at runtime.
- A newcomer is a brand-new sign-in: 0/0, no membership.
- Membership circles are per direction.

## Use cases in tests

- For a named focus use case, acceptance is the whole workflow end to end
  (owner, 2026-12-15).
- A class or club scenario is a test case, not the product. Take no product decision
  from it alone (owner, 2026-11-14).
- Prove the role model with a single-person, single-tool e2e leg. Multiple vendor
  assistants are a feature, never a requirement (owner, 2026-12-02).
- Include a cross-OS handoff test in acceptance where a workflow is shared between
  members (owner, 2026-11-10).
- Data and view tests: the data is readable with no view, and two members see the same
  data through different views (owner, 2026-12-10).

## Tests of outside tools

- A benchmark or test of an outside tool is never run as ad hoc scripts on a host
  (owner, 2026-12-10):
  1. Turn the tool into a Bash# app under `examples/`, with the third-party package in a
     fenced block.
  2. Run that app on the test hosts.

## Observability during runs

- Missing logs, traces or progress found during a run is in-sprint priority work,
  delivered before the next run (owner, 2026-11-30).
- A long run's ETA is data served by the CLI and shown on the UI.
