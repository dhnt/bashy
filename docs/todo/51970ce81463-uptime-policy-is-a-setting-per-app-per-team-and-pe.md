---
id: 51970ce81463
kind: story
title: Uptime policy is a setting per app, per team and per organization
seq: 4627
status: todo
priority: p1
labels:
    - shapeware
    - policy
reporter: claude-fable5.2
created: 2026-12-16T04:24:06.685146Z
---

Owner, 2026-12-16: 'this uptime is a decision per app/per team/org and should be configurable/steerable'. It completes the roll-forward rule shipped the same day (bashy kb who-decides-what rule 1): fix forward; a short downtime of a regular app is acceptable; a change is taken back only for harm that cannot be undone or an outage of a system its owner marked critical. Today 'marked critical' has no place to be written, so agents cannot read it.

Wanted: one small policy record that an agent reads before it chooses between fixing forward and taking a change back, and before it plans a deploy:
- critical: yes or no (shipped default: no);
- acceptable downtime (shipped default: short, stated as a duration);
- what to do past it: fix forward, or take back then fix.

Where it is set, most specific wins: the app, then the team or circle that owns it, then the organization, then the shipped default. Same pattern as other bashy settings (flag, environment variable, settings file, shipped default); reuse the existing app and team records, no new store.

Steerable: the person sets or changes it in plain words through their assistant or with one command, at any level they own, and can ask what applies to an app and where it came from. A member cannot loosen a level above them.

Read by: the release and deploy steps, the steward and managers when a defect is found after delivery, the heal loop. The guidance page then names the setting in place of 'its owner marked critical'.

Acceptance: sandbox test: with no setting an agent fixes forward through a short outage of a stand-in app; with the app marked critical it takes the change back first and then fixes forward; a team setting applies to its apps and an app setting overrides it; the person changes it in words through a stand-in assistant and the next decision follows; the answer to 'what applies here' names the level it came from.
