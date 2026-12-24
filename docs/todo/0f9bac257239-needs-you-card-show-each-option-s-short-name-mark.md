---
id: 0f9bac257239
kind: enhancement
title: 'Needs-you card: show each option''s short name, mark the default, and say what Decline all does'
seq: 4762
status: done
priority: p1
labels:
    - ui
created: 2026-12-17T17:07:11.252025Z
assignee: zcode-glm-5.4
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
closed: 2026-12-24T06:55:34.308285Z
closed_by: claude-44adbcd5
submitted_by: zcode-glm-5.4
submitted: 2026-12-24T05:42:01.385885Z
---

Sprint 968 scope (2026-12-23, the owner asked again: "no details for needs you"). One shared card, all of the original text below, and:

1. The card opens to the details: who asks, in plain words what happened or will run, what each answer does, the sprint or todo it belongs to, and what it may cost. Same fields as `bashy approve show`.
2. A report that needs no decision (kind info or triage from the automatic error intake) is never drawn as a decision. It stands apart, folded, with its count and one "Clear all reports" button.
3. A report whose text is fully redacted is not sent to a person at all: it stays in the host intake (see abf74abba84e for the redaction itself).
4. An open request never closes or changes under the reader while the board refreshes.

Prior art: inside, `approve show` and the shared card part (eea58459, 69cfb091); outside, GitHub's review requests and phone notification groups keep reports apart from actions. Only the idea is taken. Pitfall: a clear-all must never answer an approval, a decision or a tagged request (money, credentials, security, access, delete, deploy).

Tests: one per point, on the shared part and on the page; clear-all with one real approval among five reports leaves the approval open.

## Original text

Owner 12-17, on the local sprint board's Needs-you list, request 6c24a69d (a decision with options sheet and drive, default sheet). The owner found it 'a little confusing' and asked 'why not all default the first?'. What the card showed, read from the page: three choices in a column: 'I type them myself from the prompt list (browser or phone) (recommended)', 'Drive Duet through my browser anyway, I accept the terms question', 'Decline all'. Findings: (1) the option keys (sheet, drive) that agents and the CLI use are not shown, so an agent's advice 'choose sheet' matches nothing on the card; (2) the default is first, but nothing says it is the default or that it applies by itself at the deadline; 'recommended' is at the end of a long sentence; (3) 'Decline all' sits with the answers as a third option and does not say what 'all' is or what happens next; (4) the age reads 'asked just now ago'. Wanted, same part for every card (one UI part, every tool): the default always first and labelled 'default, applies at DEADLINE'; each option as KEY plus its sentence; decline set apart from the answers with its effect stated. CLI parity: bashy approve show already lists option keys and default.
