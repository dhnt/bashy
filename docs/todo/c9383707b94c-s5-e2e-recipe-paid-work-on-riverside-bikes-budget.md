---
id: c9383707b94c
kind: test
title: 'S5 E2E recipe-paid-work on Riverside Bikes: budget to payout, agents only, fakes only'
seq: 4784
status: done
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:50.277494Z
assignee: agy-gemini4-carbon
sprint: 965
sprint_id: 7c1b26a0-ca02-54bb-b3d0-428d961badbe
sprint_title: 'Both demos work on current code: Riverside Bikes and the on-call elf (Santa Mode)'
points: 3
closed: 2026-12-24T07:39:24.777267Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T07:39:24.11575Z
---

MVP scope (2026-12-23, moved from Sprint 928; this part is what to do):

The recipe code is merged. Run recipe-paid-work seated in containers on the gate host, on the current pins, and fix only what the run shows. Every step passes by name; no step may be skipped for a product gap. Fakes only: no real money, no real contracting site.

## Original text

Plan docs/plan-paid-work-workflow-e2e.md, story S5 (read sections "Assumption", "One runbook", "The workflow" first). Add the recipe-paid-work row to bashy/tests/starter-gate-e2e (README.md explains the harness; members_test.go is the closest journey: card, directory publish/search, sign-up, chat, meet shape claim, team setup, shape wish/verify/approve; recipe-aoc is the A/O/C row on Riverside Bikes). Reuse that harness; add no new transport, runner or sandbox.

Named subtests, one per step, each persona's agent stand-in calling ONLY `bashy paid-work ...` (bashy/examples/paid-work/paid-work.bsh; skill guide at the top):
1 owner: job create (sprint budget range + weights, team card summary, shape scope for circle work-apps on the starter app);
2 owner: job post --venue freelancer (fake Freelancer.com on loopback, FREELANCER_API; template: the fake in bashy/examples/freelancer/freelancer_test.go) and --venue directory;
3 owner: job bids, job screen --candidate (two bidders), job award (winner) -> member invite into work-apps; the losing bidder gets nothing;
4 contractor: work accept, work claim, shapes the app (the gate's existing stand-in patch), work submit (shape submit --story);
5 owner: job approve (shape approve + sprint accept);
6 contractor: work claim-pay; owner: job pay -> freelancer milestone release on the Freelancer leg, PayPal payout (fake PayPal on loopback, PAYPAL_API; template bashy/examples/paypal/paypal_test.go) on the directory leg;
7 the ledger (bashy sprint budget ledger N --json) holds one paid row per story with venue and ref.
Approvals: every money write raises bashy approve request --risk money; the owner's delegate answers it (bashy approve delegate --to AGENT --allow-risk money from the fake person's environment, then the delegate agent's bashy approve allow), the pattern this gate already uses for delegation. The run FAILS if any step needs a person.
Legs: freelancer venue; directory venue; one single-person single-tool leg (one stand-in holds owner and contractor seats).
Negatives (each its own subtest, expected refusal text asserted): claim-pay before approval; bid outside the range; payout without approval (pending, nothing sent); replayed payout (one send); with the job done, no amount appears in any committed file of the story repo.
Depends on S4 (4a9a84defd87: shape submit --story records the assignee); if S4 has not landed, mark that one assertion NOT_RUN with the reason, as the gate does for seated cases.
Rules: Go; fakes only, no real account or money; NEVER podman, containers or VM on this machine: native preflight only here (bashy dag -f tests/starter-gate-e2e/dag.md native with a recipe selector), the seated container run is the manager's on the gate host; existing rows must stay green by name; commit trailers Sprint: #926 / Story: #4784 / Story-ID: c9383707b94c.
Verify: cd bashy && GOWORK=off go vet ./tests/starter-gate-e2e/... && GOWORK=off go test -count=1 -run 'TestStarterNamesStayInData|TestNegatives' ./tests/starter-gate-e2e/

## Gate run (dispatched 2026-12-17 after the code landed on bashy main ac845453)

The recipe code is merged. This run proves it: the seated container run of recipe-paid-work on the Windows test host's Linux lane (STARTER_GATE_RECIPE=paid-work, the starter gate's container target, from a fresh clone at umbrella main). Do NOT rewrite the recipe; fix only what the run shows, root cause first, each fix with its test. Never podman, containers or a VM on the dev box. The host-specific venue steps (claim, elevation, command form, retries) are in the sprint card's continuity record: read `bashy sprint show 926`. Done when every named recipe-paid-work case is PASS (or NOT_RUN with a stated reason that is not a product gap) and the existing rows stay green by name; then `bashy sprint submit 926 c9383707b94c -m "<case counts, evidence path, fixes with root causes>"`.
