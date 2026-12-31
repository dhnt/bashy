---
id: ce1cad973611
kind: improve
title: 'Meeting rooms: show the role and level badge in the new-room dialog and the steward line'
seq: 1798146417
status: todo
priority: p3
created: 2026-12-31T09:15:43.846346Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

Follow-up of a19d731c870c. The shared part is window.bashyBoard.agentBadge(badge) in pkg/webconsole/artifact/dashboard.js; the data is team.Badge. The session list in the steward dashboard of the rooms has it already. Left: pkg/meet/web/src new-room-dialog.tsx, steward-dashboard.tsx (gear line) and steward-panel.tsx print 'L'+band. The rooms page is a built bundle: it needs a pnpm build, which the dev computer cannot do. Add badge to the agents and steward records in pkg/meet, load the shared script, rebuild pkg/meet/artifact. Contract A-185 and A-186. Second gap, separate: no record holds how often an agent's work was accepted the first time, so the card says 'not known yet' for everyone.
