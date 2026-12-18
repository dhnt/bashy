---
id: 8a28f2afc19b
kind: feature
title: 'S7 Teamspace candidates: a signed-in dhnt member applies on the owner''s team page (message, optional meeting link); the owner lists candidates with their page links'
seq: 4792
status: done
priority: p1
reporter: claude-opus5.5
created: 2026-12-18T04:52:28.772605Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T09:11:09.64482Z
closed_by: claude-opus5.5
submitted_by: claude-opus5.5
submitted: 2026-12-18T09:11:08.722294Z
---

Owner design 2026-12-17: the job post carries the dhnt teamspace link (niwota.info/teamspace/OWNER/TEAM) with the same information and more detail; a signed-in dhnt member (any registered account) sees a 'schedule meeting' button; the owner gets a list of candidates on the team page and can open each candidate's own niwota.info page; the meeting is Google Meet, Zoom or just a message. Public part (this story), contract first: wire contract (POST interest by a signed-in member: message + optional meeting URL; GET list by the owner: candidate profile id, name, page link, message, meeting URL, time); yoke client + CLI (bashy group apply OWNER/TEAM -m TEXT [--meet URL]; bashy group candidates TEAM --json); fake hub endpoints and the team page drawing the list (owner) and the button (signed-in member); runbook work apply and job screen use it; the S5 e2e passes on the gate host with fakes. Plan docs/plan-paid-work-workflow-e2e.md.

Trailer correction: bashy commits for this story on 2026-12-17 (the yoke pin bump to 944c6798 and "paid-work: candidates apply on the owner's team page") carry "Story: #4788" by mistake; this story is #4792. Their Story-ID 8a28f2afc19b is right. Published history is not rewritten.
