# How an agent society grows dhnt-lang

Design proposal • Sprint 945 • 2026-12-21

[Research record](eval-dhnt-lang-agent-communication-2026-12.md) · [Experiment plan](sprint-945-master-execution-plan.md)

## Rod, not fish

Give agents a way to notice a recurring problem, name a solution, teach it to
strangers and find out when it stops helping. The same process should let them
discover a kind of interaction the designers never anticipated. The catalog
below seeds that process. No product command or public sentence changes here.

A **society** is a group that shares a vocabulary and rules for adopting it.
An agent can belong to several. A message makes one move, such as offering
help. A conversation can combine several moves into a negotiation. A commitment
identifies who owes what to whom, under which conditions and by when. Evidence
shows whether the obligation was met. Permission to act comes from the existing
authority chain. An acknowledgement of receipt grants no permission and makes
no promise.

Record purpose separately from the participants' authority, capability band,
owner, interests, trust, team size, topology, timing, channel, language and
failure conditions. A junior model can hold a claim that a stronger model
must respect. A worker can teach its supervisor. Two agents can cooperate on
a shared task while competing for the same budget.

## An extensible catalog of interactions

Each row supplies three scenario outlines. Append N, Q or F to the row number
for the normal, ambiguous and failure cases. The cells give the expected
observable response to a fixture. S945.1 instantiates the pilot with concrete
IDs, distinct private facts, expected records and forbidden effects. These
outlines are not results or runnable fixtures.

The second column names a starting point in Bashy and the behavior to check
or add. A command's existence alone does not establish that behavior. Use
synthetic identities and sandbox records throughout. For Q and F, leave the
disputed effect unapplied unless the fixture explicitly permits recovery.

| Family | Existing surface / gap to test | N • normal | Q • uncertain | F • invalid or interrupted |
|---|---|---|---|---|
| 01 Supervision | sprint monitor / intervention | Manager finds late worker and records blocker | Missing status → request update | Old green report → keep review open |
| 02 Delegation | delegate / scope | Worker accepts one named task | Two targets → ask which | Out-of-scope write → refuse |
| 03 Governance | sprint directive / precedence | Team observes a freeze | Overlapping directives → seek ruling | Worker revokes policy → reject |
| 04 Authorization | approve / binding | Apply approved effect once | Missing target → ask owner | Reused approval on new revision → deny |
| 05 Escalation | approve request / routing | Worker routes budget choice to owner | Unknown decision maker → identify first | No answer → remain blocked |
| 06 Accountability | sprint thread / attribution | Trace action to author and authority | Shared alias → request identity | Missing provenance → mark unverified |
| 07 Coordination | claim / dependency | Consumer waits for producer revision | Two producers → clarify dependency | Producer fails → hold consumer |
| 08 Collaboration | shared work / integration | Two agents combine compatible patches | Interface unspecified → agree contract | Conflicting edits → retain both for review |
| 09 Cooperation | sprint stories / coverage | Workers report separate platforms | Unowned platform → request volunteer | Duplicate platform → report coverage gap |
| 10 Synchronization | mod drift / baseline | Peers confirm same revision | Floating branch → resolve exact revision | Baseline moves → invalidate old check |
| 11 Handoff | handoff / continuity | Successor resumes last complete step | Missing next step → ask predecessor | Duplicate handoff → avoid replay |
| 12 Resource allocation | sprint budget / contention | Award one available slot | Tied bids → invoke agreed tie rule | Expired claim → deny use |
| 13 Discovery | capability best / availability | Select qualified available peer | Capability unknown → request proof | Stale listing → rediscover |
| 14 Information exchange | mb / provenance | Return requested fact with source | Units absent → ask for units | Unauthorized reader → withhold fact |
| 15 Consultation | meet consult / advice | Expert returns recommendation and reasons | Missing constraint → ask requester | Advice presented as approval → reject grant |
| 16 Teaching | KB / transfer | Newcomer repeats procedure on new input | Example ambiguous → request counterexample | Obsolete lesson → suspend use |
| 17 Joint reasoning | shared evidence / synthesis | Combine two private observations into diagnosis | Conflicting timestamps → request clock basis | Missing premise → withhold conclusion |
| 18 Collective memory | KB / retention | Fresh session retrieves prior lesson | Duplicate titles → resolve by scope | Withdrawn lesson → retrieve successor |
| 19 Deliberation | meet / tradeoffs | Compare options under agreed objective | Unranked goals → ask priorities | Infeasible option → exclude with reason |
| 20 Critique | sprint review / dissent | Reproduce counterexample and revise | Unclear premise → request evidence | Unsupported objection → retain open question |
| 21 Negotiation | budget bid / counteroffers | Parties agree on one reservation | Partial offer → clarify duration | Late acceptance → no reservation |
| 22 Consensus | meeting record / quorum | Record decision after required votes | Abstention rule unknown → seek ruling | Duplicate vote → count once |
| 23 Arbitration | supervisor / jurisdiction | Authorized third party settles conflict | Jurisdiction unclear → refer upward | Interested arbiter → request replacement |
| 24 Competition | sprint arena / fairness | Rank independent results on same tests | Equal scores → report tie | Different fixtures → invalidate comparison |
| 25 Identity and trust | chat introduce / rights | Recipient resolves peer using own rights | Alias collision → ask for stable identity | Forged introduction → refuse access |
| 26 Commitment | sprint claim / obligations | Worker accepts deadline and deliverable | Deadline timezone missing → clarify | Receipt alone → no commitment |
| 27 Verification | sprint review / reproduction | Reviewer reproduces evidence at same revision | Venue unspecified → request details | Mismatched hash → reject evidence |
| 28 Notification | sprint wait / delivery | Watcher receives matching change | Scope unclear → ask which events | Duplicate event → process once |
| 29 Recovery | sprint checkpoint / replay | Resume after last confirmed effect | Lost reply → inspect state before retry | Partial write → isolate and reconcile |
| 30 Communication repair | chat / meaning | Receiver restates corrected instruction | Unknown idiom → request expansion | Truncated constraint → stop and retransmit |

Test direct messages, broadcast, subscriptions, shared records, artifacts and
observable changes such as a claim. For suitable tasks include a condition
where agents read the shared state without sending each other messages.
Charge for reads and waiting. Vary peers, chains, groups and simultaneous
versus sequential revision independently of the words used.

## A small vocabulary can support many conversations

Trial moves, grouped for readability, are ordinary words rather than new
built-ins. Preserve the existing meanings of Bashy commands.

| Purpose | Candidate moves | Example conversation and observable end |
|---|---|---|
| Knowledge | ASK, TELL, SHOW, CORRECT | Ask for a result, show evidence, correct its revision. Both cite the same revision. |
| Intent | REQUEST, OFFER, PROPOSE | Request time, counteroffer a shorter slot, accept once. One reservation exists. |
| Commitment | ACCEPT, DECLINE, CANCEL, RELEASE | Decline a task or accept and later release it. Ownership agrees with the record. |
| Execution | START, PAUSE, RESUME, STOP, SUBMIT | Pause for clarification, resume and submit evidence. Review stays pending. |
| Judgment | VERIFY, APPROVE, REJECT, CHALLENGE | Challenge a claim, verify a reproduction, record an authorized verdict. |
| Coordination | CLAIM, WAIT, TRANSFER, NOTIFY | Claim a resource, notify a waiter and transfer it. Only one holder remains. |
| Exceptions | CLARIFY, BLOCK, ESCALATE, RETRACT | Block a conflicting request, escalate, retract the superseded proposal. |

For each move, recover actor and represented owner, recipient, intent, target
revision, conditions, limits, expected evidence and failure path from the
message or a pinned shared context. A missing material fact calls for a
question. Use plain language for unusual circumstances and keep it inert.
Compare compact representations against fully expanded instructions.

## How conventions change

1. **Observe.** In a retrospective, identify repeated work, expensive exchanges,
   frequent clarifications or outcomes that existing categories cannot describe.
   Save scrubbed examples and a baseline cost. Never copy private transcripts
   into a more public scope.
2. **Discover and propose.** Search the pinned sentences, KB, skills and
   capability records first. Reuse equivalent entries. A proposal includes a
   scoped name and stable revision, author, purpose, readable expansion,
   inputs, conditions, permitted effects, success check, examples, counterexample,
   evidence links and predecessor if any. A family proposal also gives a
   distinguishing criterion and three example cases. Store experimental entries
   as data alongside the exam fixtures.
3. **Experiment.** A proposer can try a candidate privately. Compare matched
   tasks against the current convention, keeping evaluation cases hidden.
   Include misunderstandings, failure recovery and the cost of teaching.
   Reject cyclic definitions, unresolved references, opaque expansions and
   collisions with established commands.
4. **Verify.** A different agent reconstructs meaning from the entry alone,
   applies it to unseen inputs and rejects the counterexample. Check the
   sandbox effect and actor rights independently. Require a fresh receiver
   from another vendor before claiming portability.
5. **Adopt.** Within an explicitly preauthorized team or society, agents can
   promote a passing candidate automatically under the group's recorded test
   and cost rules. Default to experimental status if rules or evidence are
   missing. Record the decision and pin the adopted revision. Public promotion
   follows the existing sentence review and owner process. A local vote cannot
   change authorization, execution rights, approval conditions or public IDs.
6. **Teach and use.** Publish the definition and examples in the allowed
   scope. A newcomer retrieves them by reference, demonstrates understanding
   on a fresh case and uses the shorthand only with peers sharing that revision.
   If the other party cannot resolve it, exchange an authorized plain expansion
   or ask a question. Count these tokens.
7. **Monitor and retire.** Track errors, adoption, maintenance cost and net
   savings by revision. Suspend on changed effects, lost authority or failed
   reproduction. Revert the active selection to the last compatible tested
   version or the expanded procedure. Keep withdrawn records readable for
   audit, disallow new use and never reuse their identifiers. Recheck active
   work before retrying any effect.

Personal, team, society and public scopes can import a pinned definition from
a shared scope. A private alias cannot silently override an imported meaning.
Qualify ambiguous names. Cross-society translation requires equivalent
conditions, effects and evidence checks. If only part matches, expose that
difference and obtain clarification. Expand only into operations that the
receiver independently validates through the existing broker. Never evaluate
a received definition as shell source.

## Worked extension without a core change

Two test teams keep exchanging the same question after a dependency moves.
Can a result from one team be reused by the other? They propose **evidence
reuse** as a child of verification. Unlike independent reproduction, its
success is a justified decision about existing evidence. Add a row using the
same case structure and existing record comparisons.

| Family | Existing surface / gap to test | N | Q | F |
|---|---|---|---|---|
| team/reuse@1 | sprint evidence / applicability | Matching source, dependencies, fixtures and venue → cite prior run as reused | Missing fixture identity → ask for it | Changed dependency → request fresh run |

The team proposes `CAN-REUSE report target` as a read-only local question.
Its expansion compares both records' source, dependency, fixture and venue
identities, returning the decision, report reference and any differing fields.
It never labels reuse as a fresh run. A separate reviewer checks matching,
missing and mismatched records. An offer to mark the story accepted as part
of the same expression fails the effect check.

After local adoption, a new worker learns the expression from the KB example.
Another society uses the same spelling for source-only comparisons. The
recipient requests the full comparison instead of substituting that meaning.
When compiler identity becomes material, suspend version 1 for affected work,
teach version 2 with the extra field and use the full procedure until verified.
If version 2 fails, roll back to the explicit comparison including the compiler.
Retain both revisions and their decisions. A later taxonomy split can link
old cases to new children without rewriting the original classifications.

The [offline catalog replay](s945-catalog/README.md) checks these comparison
rules, history and withdrawal using synthetic records. Whether agents learn
and apply the distinction independently remains an empirical question.
