---
id: 84c9cc330f1e
kind: task
title: Resolve the S4 caller eligibility contract before teaching the sentence
seq: 4925
status: done
priority: p1
reporter: instance/09cfd9a8-0d94-46d5-bdb7-e44d7dea23e0
created: 2026-12-20T04:40:02.112926Z
assignee: claude-opus5.5
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
closed: 2026-12-21T11:34:57.577474Z
closed_by: claude-opus5.5
parent: 8aaa9783199f
depth: 1
---

Sprint 944 preflight at yoke f3dd8c45. The planned caller eligibility refusal is not established by the current behavior. See the sprint review for isolated case results. Keep S4 unpublished. Review the intended rule with the owner, then verify it with contract assertions for eligible, ineligible, owner-only and override cases before reconsidering the list. No approval-policy changes in 944.

## Candidate rule and recommendation, 2026-12-21 (for the supervisor's decision)

**What the 944 case found, at source** (yoke 238fd403). `bashy approve allow ID --on-instruction "WORDS"` (the S4 sentence) is checked in `yoke/pkg/ask/need.go` `checkNeedDecider`. When the caller is an agent and gives an instruction, it is accepted after one check only: a request carrying a non-delegable risk (deploy, security, credentials, money, delete, access) is refused for an allow, while a plain deny is accepted. Nothing checks who the agent is. Any agent on the host can record a decision "on the person's words": a worker, the requester itself, or an agent holding no seat. That is why "S4 is refused when the caller is not in the request's chain" failed.

**What the existing owner rules already say:**
- The flag's own help: "the person's own words asking you (their assistant) to decide this for them".
- Shipped kb "Working rules for agents", rule 2: the assistant seat is the last agent before the person. A request the approval chain reserves for the person cannot be allowed on the assistant's word, even when the person said yes in words.
- kb "Secrets, approvals, delegation and the steward":
  - The chain is steward, then assistant, then owner.
  - An agent cannot seat itself as assistant.
  - The assistant link answers untagged requests by role alone.
  - An agent's allow counts for a person only under that person's delegation that names it.
  - An agent never decides its own request.
- CLAUDE.md ("Agents do the work; people decide") and the workflow page: the assistant is a seat of the owner, held by whichever of the owner's sessions is active; a person's input arrives through that seat.

**Candidate rule, in plain words.** Only the agent holding the person's assistant seat may record a decision on the person's words, and never on a request it filed itself. Risk-tagged requests stay the person's to allow, as now.

**Cases that must keep working:**
1. The seated assistant allows an untagged request on the person's words. It is recorded with by = the assistant, on behalf of the person, via instruction, and the words kept.
2. The person overrides that decision afterwards (`approve override`). It still works.
3. The seated assistant denies a risk-tagged request on instruction: accepted (it grants nothing). Its allow on instruction: refused, as now.
4. The person decides in person (human caller): unchanged.
5. The steward or a named delegate deciding through a delegation or a request route, without `--on-instruction`: unchanged.
6. `bashy team take assistant --on-instruction` (the person seating an assistant in their own session): unchanged. It is how the seat is filled, and it is outside this check.

**Cases to refuse**, with the fix named in the error (`bashy team show` to see who holds the seat, or the person decides):
7. An agent that does not hold the person's assistant seat (a worker, a manager, a steward).
8. The seated assistant answering a request it filed itself.
9. Any agent when the assistant seat is empty.

**Where it goes.** One check in `checkNeedDecider`'s instruction branch: the caller must equal `team.RequestHolder("assistant", scope, now)` for the request's person and scope, and must not be the requester. The contract gets one assertion per case above, written first (spec first; story 947-5 is reviewed by the supervisor before merge).

**Recommendation: adopt the candidate rule as written, without going to the owner.** Each part of it is already stated by an existing owner rule (the seat, no self-decision, risk stays with the person). It changes no policy; it enforces the stated one where the code does not yet. The one point that would be a policy choice, letting a steward or a sprint manager answer on the person's words as well, is NOT proposed: rule 2 gives the steward technical decisions of its own, not decisions on the person's words. S4 stays unpublished until the contract assertions pass.
