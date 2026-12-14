---
id: e8422d299b29
kind: bug
title: S869-B1 signed-in today shows the account, Sign out, Switch account and All apps
seq: 4408
status: done
priority: p1
labels:
    - hosted
created: 2026-12-14T17:02:09.307611Z
assignee: codex-577dc41b
sprint: 869
sprint_id: 0c354a3d-87ba-5744-95df-39514e0c73b6
sprint_title: 'today: a way out, a stats line and links'
closed: 2026-12-14T17:50:25.986248Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: a signed-in person on today at the hosted site has no visible account, no way to sign out or switch account and no link to the apps page; signing out is possible only by knowing an address. Root cause (recorded 2026-12-14): the signed-in root was changed on 2026-12-08 to serve today directly, as a page of its own, and the account controls of the shared layout were not carried over.
Behavior: the hosted today page draws one thin strip: the signed-in account, Sign out, Switch account, All apps. It appears on both addresses that serve today and on both forms of the page. Signing out from the page ends on the public page with the session cleared; existing callers of sign-out keep working. Signed out, there is no strip. The strip is drawn by the hosted page because the person's machine does not know the browser session.
Depends on: Sprint 866 ended (S866-5 changes the same sign-in code).
Verification: hosted sandbox tests with a fake account on each address, extending the existing signed-in today test: account shown, sign out, switch account asks the provider again, all apps reaches the apps page. Merged to dev and verified on the gate host; no deploy.
