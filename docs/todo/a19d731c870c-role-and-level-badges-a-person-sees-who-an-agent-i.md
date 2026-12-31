---
id: a19d731c870c
kind: feature
title: 'Role and level badges: a person sees who an agent is and what to expect, on Team, chat, Sprint and in the terminal'
seq: 1798146414
status: todo
priority: p2
labels:
    - ui
created: 2026-12-31T08:50:46.68797Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

# Role and level badges (design, 2026-12-31)

Owner's words: "enhancement for chat/team/sprint agents serving as personal assistant/steward and maybe sprint manager too. e.g add visual indication for their chevron rank status such as an designated icon/color etc. details left to you to properly design. this is for human users and also indication of band levels so humans will be aware of who he/she is dealing with the expectatons of the agent/tool/model performance?"

Look: preview.html beside this file (light, dark, phone width). Not built.

Rules
1. Two separate marks. ROLE = icon + colour + word (assistant: speech bubble; steward: house; sprint manager: flag; worker: wrench). LEVEL = as many chevrons as the level, always with the text L1..L5, neutral colour. Colour is never the only sign.
2. Level honesty. Thin chevrons + "estimate" unless band_source is measured or derived (thick + "measured"). Unknown or 0: a dash and "Level not known", never drawn as low. Terminal keeps the existing `~`.
3. Role comes from the live chain, level from the agent registry. Compute both; store neither in a record (docs/agent-bands-and-nicknames.md: a band is never persisted).
4. One shared part, one source of data, used by: Team (chain, work, members, choose list), chat list and chat header, Sprint page, meeting rooms, and the terminal. No second copy of icons or wording.
5. Tap, hover or keyboard focus opens a card: Expect, Take care, Runs on (model, app), Our record (first-time acceptance, or "not known yet"). Wording per level is in the preview; keep it equal to the shipped kb page on levels.
6. A manager below L4 gets one neutral line, "Below the usual level for a manager (L4)". It does not block. Related: todo 9f6b1217e29d.
7. An agent with two roles shows the highest in the chain; the card lists all. A holder outside the team shows its role and "Level not known".
8. The badge informs only; it grants no right. A phone sees role and level, no sprint title or task (same rule as teamChain).

Found in the code (yoke 6adc8dd5): the Team page data (pkg/webconsole/team_roles.go, pkg/team) has the role but no band; add band and band_source. agents.js, board.js and the meet pages each print "L"+band in their own way, without the estimate mark; replace these by the shared part. The marks in team.js MARKS stay for state; do not reuse those shapes.

Checks: contract first. Each role; levels 1 to 5; estimate, measured, unknown; two roles; manager below L4; role holder outside the team; phone view hides titles. DOM tests at desktop and 390 px, light and dark, keyboard and screen-reader label. Terminal output without colour.

Files: ~/.bashy/handoff/s1005-rank-badges/ (preview.html, DESIGN.md)
