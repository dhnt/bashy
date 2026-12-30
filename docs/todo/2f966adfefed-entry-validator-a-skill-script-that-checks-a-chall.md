---
id: 2f966adfefed
kind: feature
title: 'Entry validator: a skill-script that checks a challenge entry before it is submitted'
seq: 1798146351
status: assigned
priority: p1
labels:
    - examples
created: 2026-12-30T19:02:57.656736Z
due: 2027-01-13T00:00:00Z
assignee: zcode-glm-5.4
sprint: 1009
sprint_id: dee2e364-9ea2-513f-9db7-07b061499c33
sprint_title: 'Coding challenges: find them, and a guided way to enter; first run on the DEV New Year Challenge'
---

Owner, 2026-12-30, verbatim: "yes. ules, idea, plan, build, demo, writing, check, submit, look back === validate before submission - a skill-script for validation/ and reminders for due date etc. and maybe a simple web ui tracker etc."

Stage 7 (Check) of the guide 11fed8bddd53, as its own skill-script that can be run at any time, also on an entry not made with the guide. It reads the challenge data file and the entry (repository, post draft, demo files) and prints PASS, FAIL or PERSON for each requirement, with the reason and the rule it comes from. PERSON means only the entrant can confirm it: age, residence, employer policy, own work. Unknown is never PASS.

Checks by script, without AI: required tags; template sections filled; links answer; repository public and with a licence; first commit inside the entry period; README steps run from a fresh clone; demo present; credits and AI disclosure present; secret and private-data check on repository, post and media text; time left, with time zone. Judgement (does it answer the prompt, are claims true) is advice by a second agent, listed apart, never a PASS.

Rules: it only reads and never publishes. Challenge facts come from the data file, so a new challenge needs no code change. The guide does not offer Submit while any FAIL is open or a PERSON line is unconfirmed. The result names the exact version checked (commit and post hash); a later change makes it out of date.

Done: tests with stand-in data and no network, one good entry and one broken entry per check; run on our DEV New Year entry (08bfde1b6d69); reviewed by another vendor.
