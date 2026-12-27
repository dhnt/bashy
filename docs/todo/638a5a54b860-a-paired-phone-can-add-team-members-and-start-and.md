---
id: 638a5a54b860
kind: enhancement
title: A paired phone can add team members and start and stop them
seq: 1798146080
status: done
priority: p1
created: 2026-12-26T09:06:18.866156Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T11:58:45.973902Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T11:58:03.662106Z
---

Owner, 2026-12-26: "on phone, no way to add team member? a bug or by destng", then on the answer (by design, for security): "not able to add member but still could steer from phone so the security reason does not hold. add it. as this is lan, the moment, user scanning qr is to assume human understands the risk".

This replaces rule 3 of 1f99e10081de (Team read only on a phone) and the start refusal for phones in the phone access contract (PHONE-SECURITY.md, local Today, rule 2).

Rules
1. A phone paired with a code that includes Team can add, stop and remove members on the Team page, and start a member from Today with the sprint list, as on the computer. Reading "add it" to include starting: a member that cannot be started is of no use on the phone. The owner was told this reading and can correct it.
2. No extra tick and no second question: scanning the code is the consent. Above the code one plain line says what it gives: "This phone can read, write to, add, start and stop your agents."
3. Not included, stays on the computer: "May work without asking me first", making or managing phone codes, app passes, approvals, shaping, the terminal of an agent. The page says so in one line where the control would be.
4. Phones paired earlier keep what they were given; a new code is needed. The page tells them so.
5. Unchanged: live grant and exact route checked on every request, same network only, same origin, grant removed or access turned off stops it at once, audit entry for every add, start, stop and remove with the phone's name.
6. The layout works on a phone screen: the add form, the agent and sprint choice, the stop confirmation.
Contract first, red first: each action allowed with a new code, refused with an old one, without Team, after removal; the excluded actions refused by the server; browser test at phone width.
