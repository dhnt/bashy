---
id: aaee4512bf4e
kind: bug
title: 'A circle lease fits the work: offers state system and size, the best fit is taken, a full local pool can try the circle'
seq: 4570
status: todo
priority: p1
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:39.843002Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

Yoke a0bc7f20 pkg/weave/weave_story.go:1648–1656 exposes circle and vendor. circle_client.go:59–95 tries matching links in file order, requests by band and vendor and returns after a successful lease. circle_host.go:102–113 filters by minimum band and prefers the vendor. Neither circle_wire.go:32–41 nor pkg/agentpool/offer.go:11–18 has a top-level OS or hardware requirement. Local capacity admission does not select a target OS or requested machine size for setup C.

TestS896Placement enumerated handoff flags, circleMessage and Offer fields. None of those top-level fields specifies target OS, CPU, memory or disk. The selector does not interpret nested terms as placement criteria. TestCircleSpare and TestCircleQuotaFloor covered capacity controls separately. See parent 9e0ad5cda6b6 for the offline probe source and log.

## Widened and raised to p0 (owner, 2026-12-16): one supply for the circle, placed by itself

The ideal stated by the owner: all agents of a circle work as one team and the circle's CPU, memory, disk and model quota are one supply (docs/plan-remote-agent-worker.md, "The ideal this serves").

Evidence for the need, same day: three handoffs on the dev box were refused with "no L4 capacity: limited by available CPU, memory or disk" while another outpost of the same owner was idle with a signed-in agent tool. A manager had to stop and free disk by hand.

Add to this story:
1. Spill-over: when the local pool has no room or the work does not fit the machine (system, size, what the machine may run), the dispatch places the seat on a member outpost that has room and fits, with no choice or question from the manager. Each serving owner's approval rule and limits still decide; a standing rule can pre-approve the owner's own outposts.
2. One view: a manager and a person can see the circle's supply (seats, CPU, memory, disk, model quota per member) and who is using what, from the existing pool and quota records.
3. The refusal that remains, when no member has room, names what is short on which machine.
Order of placement: the same machine, then the same owner's outposts, then other members.

Acceptance: sandbox with two stand-in outposts of one owner and one of another owner: a full first outpost spills to the second with no manager action; work that needs another system goes to the outpost that has it; the other owner's outpost is used only under that owner's rule; the supply view shows all three; with every outpost full the refusal names what is short where.

## HOLD, 2026-12-16: do not build from the section above

The owner corrected it the same hour: cross-vendor, cross-outpost and cross-owner work in a circle or group is NOT a new feature; it has been supported for some time. The section "Widened and raised to p0" was written without inspecting the code. An inventory of what exists is being taken now. This story is not to be dispatched until the inventory is recorded here and the story is rewritten as what remains: testing, configuration, or a specific gap with its evidence.

## Rewritten from the inventory, 2026-12-16 (the HOLD is lifted for this section only)

Inventory: docs/plan-remote-agent-worker.md, "The ideal this serves". Leasing a seat across outposts and owners of a circle is built (Sprint 872). This story is three small changes to that code, nothing new beside it:

1. An offer also states the machine's system, architecture and free CPU, memory and disk (`yoke/pkg/agentpool/offer.go`); the requester can require a system and a minimum size (`sprint handoff --circle` gains the two options).
2. The requester picks the best fit among qualifying members, not the first in file order (`yoke/pkg/weave/circle_client.go`): the same owner's outposts first, then by fit and headroom.
3. When the local pool answers "no capacity" and a circle is configured for the sprint or the outpost (a setting, off by default), the dispatch tries the circle by itself and says where the seat landed (`agentpool/lease.go:148`, `weave_story.go:1545`). With no circle configured the refusal names how to set one.

Not in this story: the hand setup of an owner's own outposts (08b6dee61ccc, ca1b694ea041), a summed view of the circle, pooling of subscription quota between members.

Acceptance: sandbox with stand-in outposts: a request that requires a system lands only on a member that has it; of two qualifying members the better fit is taken; a full local pool with the setting on lands on the circle and reports where; with the setting off the existing refusal is unchanged.
