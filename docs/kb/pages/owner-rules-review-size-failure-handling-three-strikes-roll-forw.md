---
id: 01a2933c-5d10-75a1-b427-bdeac803b78d
seq: 64
form: page
type: decision
title: 'Owner rules: review size, failure handling, three strikes, roll forward, guards'
description: How long a review may be and when an independent one is required, what to do after a first failure and after a third, the roll-forward rule, and the rules for guards and error handling. WHEN reviewing a story, a step or tool fails, tempted to retry or revert, repeating a manual step, or adding a guard; keywords review, retry, three strikes, replan, revert, roll forward, escape hatch, --force.
tags:
    - review
    - failures
    - retries
    - three-strikes
    - roll-forward
    - guards
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
---

# Owner rules: review size, failure handling, three strikes, roll forward, guards

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states "Root cause before any fix", "Least cost that proves
it", "Never overkill" and "Every error says how to fix it". This page keeps the detail
around them.

## A review is short

- A review is short and bounded (owner, 2026-12-16). It checks four things:
  1. The spec is met.
  2. The design is sound and reuses what exists.
  3. Security is not weakened.
  4. Tests exist, assert the thing, and pass.
- Read the test assertions first. Budget about ten minutes.
- A doubt becomes a named test request.
- One round. Then accept with follow-ups, or hand the story to another worker.
- Why: tests are more effective than review. Four deep review agents per story was
  overdone.

## Review scales with risk

- Review time scales with change size and blast radius (owner, 2026-12-14). For a small
  reversible change whose bugs fail loudly: skim or skip, ship, and fix forward.
- Estimate a review in minutes.
- A real review is for security boundaries, irreversible or shared state, and silent
  failure modes.
- Skip an independent review where tests and contract assertions carry the proof
  (owner, 2026-12-18).
- Always plan an independent review (another vendor, never the doer) for governance,
  security and data-privacy stories, and for changes that cannot be undone or that fail
  silently. Why: assertions cover only the cases someone thought of.
- Decide this per story at the sprint review. The rule is in the shipped supervisor
  skill.
- Do not chase a cross-vendor review for a story a passing end-to-end check already
  proves. The owner called that "grossly unnecessary overkill" (2026-12-17). Record the
  waiver and accept. A story with no test evidence may still get a short review.

## After the first failure

- Investigate after the first failure of a tool or step. Never retry before the cause is
  known (owner, 2026-12-18).
- The one exception: a refusal that names its own fix as a command. Run that command
  once.
- Steps:
  1. Read the error's source in the code and the record the tool left.
  2. Reproduce the smallest failing step.
  3. Keep the diagnosis read-only. Never feed parsed output into a mutating command in
     the same step. Print, look, then act.
- Why step 3: a reproduction script once retired another agent's instance.
- When delegating a fix, require the recorded root cause in the story. The rule came
  from a gate that repeatedly failed because it ran in the wrong venue
  (owner, 2026-11-10).

## Three strikes

Two related rules use the number three.

Repetition (owner, 2026-12-13):

- Ad hoc once is fine.
- Twice makes it a candidate for a kb page or a Bash# skill-script.
- The third time, write the reusable one first: a `dag.md` target or a skill-script.
- Why: release scripts were hand-rewritten in scratch space for three releases.

Failure (owner, 2026-12-05 and 2026-12-13):

- After three failures at the same piece of work, pause and report the three by name,
  with cause and classification. Why: hours went into review-fix cycles and gate reruns
  that each looked reasonable.
- A failed attempt is a delivery sent back, a gate run, or a reproduction. A classified
  step forward still counts.
- Keep the running count in status messages. Pass the rule to managers and workers.
- The same or a similar failure three times, or three stories added to a sprint that
  still cannot close: weigh the options and write the replan on the card. Continue if
  the current route still wins.
- Three is a pause to re-evaluate, not a stop. The hard stop is the budget (time,
  tokens, cost), never the count.
- Go to the owner only if the goal, scope or budget changes.
- Shipped as rules 5 and 6 of the kb page `working-rules-for-agents-who-decides-what`.

## Roll forward, not back

- Fix a defect with a small fix on top. Never revert, withdraw or restore an old version
  because a defect was found (owner, 2026-12-16).
- Take a change back only for:
  - harm that cannot be undone (data loss, an exposed secret);
  - an outage of a system its owner marked critical.
- Nothing is critical unless its owner says so. Short downtime of a regular app is
  acceptable.

## bashy does not foresee specific failures

- No detector or preflight per failure class (owner, 2026-12-14).
- On an error, bashy captures evidence, hands it to an agent, routes decisions through
  the chain of command, verifies, and records.
- Specific cases are acceptance tests of the generic path.
- App upgrades run unattended by default policy.

## Tools that teach themselves

- Agents should learn a tool without being told (owner, 2026-11-28). Do the right thing
  automatically where possible, and refuse with a guiding message where not.
- Scope a refusal to the verbs that need it, not all commands.
- First check whether the tool already works when instructed. Aim at self-correction on
  first use.
- The error rule ("names the cause and a fix the agent can run as written") applies to
  new and changed errors. It does not authorize a sweep (owner, 2026-12-04).

## Guards

- Every guard fails closed but offers an explicit, attributable escape hatch
  (owner, 2026-11-12):
  - a flag such as `--force` or `--yes`;
  - owned by the operator or the manager;
  - it prints what it overrides;
  - the override is recorded in evidence.
- A guard with no hatch is a defect. A path that skips a guard silently is a defect.
- Model to copy: `weave pull --force`.
- Fix false positives so the hatch stays rare.

## Security work is hardening only

- Never remove or turn off a feature in the name of security. No refactoring. Fix the
  issue and keep the feature (owner, 2026-12-08).
- Start from the smallest everyday fix. List the rest as todos.
- The owner's own authenticated chat approval stays sufficient.
- Dependency bumps are a full clean job. The override is retired and a red scan blocks
  (owner, 2026-11-22).
