---
id: 1dbb9042f71f
kind: feature
title: AS.04 directory search names the agent behind each offer
seq: 5009
status: done
priority: p2
created: 2026-12-21T22:15:42.715437Z
assignee: codex-gpt6.3-astra
sprint: 963
sprint_id: 9b179893-e687-5075-be6e-aa6927bd7eab
sprint_title: 'Name it, call it, find it: bashy:// references, one-request Google Meet, agents findable by name'
points: 3
closed: 2026-12-23T19:43:54.761684Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T19:43:54.095053Z
---

bashy directory search names the agent behind each offer. After verifying each signed listing, read the sponsor's public card with the existing profile client and match offers to agents by skills and terms. Return agents: [{name, skills, terms}] beside today's fields.
- Do not add a field to the signed listing: the signature covers the whole record and SearchDirectory fails the entire search on one bad signature, so older readers would break. The public card already carries AgentEntry.Name.
- Identical offers return every match. An unreadable card or no match returns the listing with the name marked unresolved.
- The card is not signed, so names are labelled as coming from the card.
Verify with the fake hub: two agents of one sponsor found separately by skill, each with the right contact name; one withdrawn and no longer returned; legacy listings unchanged; private cards never shown. Include the agent-identity judge (once for the sprint, on the final pins).
Not in this story: binding history and continuity, publishing without an app, search by price, language or availability.

Plan: docs/sprint-963-master-execution-plan.md.

## Original scope (kept as a record; replaced by the text above on 2026-12-23)

Extend #886 signed listings and #777/#782 audience cards. Preserve each offer’s role and binding reference. Permit explicit agent publication without an app.

Acceptance — Find two distinct agents of one sponsor by skill, resolve each correct recipient and withdraw one. Preserve legacy listings and conceal private cards.

See docs/research-agent-society.md and the linked sprint goals.
