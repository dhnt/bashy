---
id: 51970ce81463
kind: story
title: 'Delivery policy is a setting per app, per team and per organization: uptime, taking a change back, a person''s check before deploy'
seq: 4627
status: todo
priority: p1
labels:
    - shapeware
    - policy
reporter: claude-fable5.2
created: 2026-12-16T04:24:06.685146Z
---

Owner, 2026-12-16: 'this uptime is a decision per app/per team/org and should be configurable/steerable', and as a second example: 'is uat must be performed before live deployment'. The rules shipped the same day (bashy kb who-decides-what rule 1) are the shipped DEFAULTS, not the only way to work: roll forward; a short downtime of a regular app is acceptable; a person's use comes after deploy and is never a gate. An app, a team or an organization may need otherwise (a regulated product, a system people's money or safety depends on), and today there is nowhere to say so for an agent to read.

Wanted: one small delivery policy record that agents read before they plan a deploy and when a defect is found after delivery:

| Setting | Shipped default | Other values |
|---|---|---|
| critical | no | yes |
| acceptable downtime | short (a stated duration) | none, or a longer duration |
| past it | fix forward | take the change back, then fix |
| a person's check before a live deploy | not required (use after deploy) | required: named checks by named people, and the deploy waits for them |

Other delivery rules that turn out to differ by app or team join the same record; no second mechanism.

Where it is set, most specific wins: the app, then the team or circle that owns it, then the organization, then the shipped default. Same pattern as other bashy settings (flag, environment variable, settings file, shipped default); reuse the existing app and team records, no new store. A member cannot loosen a level above them.

Steerable: the person sets or changes it in plain words through their assistant or with one command, at any level they own, and can ask what applies to an app and where it came from.

Read by: the release and deploy steps, sprint acceptance (where a check before deploy is required, the rows live in the UAT sprint and the deploy step waits for them; the ordinary sprints still close on their automated tests), the steward and managers, the heal loop. The guidance page then names the settings in place of fixed wording.

Acceptance: sandbox test with a stand-in app: with no setting a deploy proceeds on automated tests and an agent fixes forward through a short outage; with the app marked critical the change is taken back first, then fixed; with a check before deploy required, the deploy waits until a stand-in person records it and proceeds after; a team setting applies to its apps and an app setting overrides it; the person changes a setting in words through a stand-in assistant and the next decision follows; the answer to 'what applies here' names the level it came from.
