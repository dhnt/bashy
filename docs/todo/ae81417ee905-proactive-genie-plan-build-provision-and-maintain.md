---
id: ae81417ee905
kind: requirement
title: 'Proactive genie: plan, build, provision and maintain the right tools and apps from a person''s activities and preferences'
seq: 4421
status: todo
priority: p2
labels:
    - genie
    - autonomy
reporter: owner
created: 2026-12-14T17:47:07.790513Z
---

Owner direction, 2026-12-14, as stated: to be really intelligent and fully autonomous, and not passively take orders from the human owner, the dhnt/bashy genie could proactively plan, build, provision and maintain the right set of tools and apps for the users, based on their activities and preferences in addition to their instructions. Eventually dhnt/bashy is fully autonomous in building and maintaining tools and apps for human owners.

What exists: docs/design-genie-live-agent-auto-activities.md (duties genie could take unasked, and the rules for anything it does unasked: declared effects, read-only runs free, a change goes through the autonomy level and the chain, one digest and not a stream of notices, act on bashy's own structured output only). The personal layer (preferences, opt-in visit memory) is planned in docs/plan-shapeware-facets-surfaces-runtime.md. The heal, learn and improve pipeline is docs/sprint-851-master-execution-plan.md. Dispatch of the work to agents is docs/design-fleet-dispatch.md (Sprint 870).

Decided by the owner the same day: this is not another go/no-go for the person. Zero people in the loop, with one qualifier: the person can revert easily through software shaping. Agents research, design, build, test, and shape the existing app or add a new one; the person is told by a banner at first access (a new feature or app stays dormant until then); a button or a spoken command puts the previous version back at once; what is never used is retired. Software shaping serves agents too.

Plan: docs/plan-proactive-genie.md (six stories, not yet reviewed). No sprint and no build until the owner's go.
