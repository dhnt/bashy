---
id: 0f9bac257239
kind: enhancement
title: 'Needs-you card: show each option''s short name, mark the default, and say what Decline all does'
seq: 4762
status: todo
priority: p2
labels:
    - ui
created: 2026-12-17T17:07:11.252025Z
sprint: 922
sprint_id: a94c5e84-642e-5d4a-8dc5-9a95c51f4f41
sprint_title: 'Vendor assistant performance tuning: response time and tokens through the assistant door'
---

Owner 12-17, on the local sprint board's Needs-you list, request 6c24a69d (a decision with options sheet and drive, default sheet). The owner found it 'a little confusing' and asked 'why not all default the first?'. What the card showed, read from the page: three choices in a column: 'I type them myself from the prompt list (browser or phone) (recommended)', 'Drive Duet through my browser anyway, I accept the terms question', 'Decline all'. Findings: (1) the option keys (sheet, drive) that agents and the CLI use are not shown, so an agent's advice 'choose sheet' matches nothing on the card; (2) the default is first, but nothing says it is the default or that it applies by itself at the deadline; 'recommended' is at the end of a long sentence; (3) 'Decline all' sits with the answers as a third option and does not say what 'all' is or what happens next; (4) the age reads 'asked just now ago'. Wanted, same part for every card (one UI part, every tool): the default always first and labelled 'default, applies at DEADLINE'; each option as KEY plus its sentence; decline set apart from the answers with its effect stated. CLI parity: bashy approve show already lists option keys and default.
