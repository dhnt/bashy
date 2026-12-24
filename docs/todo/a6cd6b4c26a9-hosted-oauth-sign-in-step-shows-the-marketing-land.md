---
id: a6cd6b4c26a9
kind: bug
title: Hosted OAuth sign-in step shows the marketing landing page with no context (no 'Sign in to let <client> use bashy')
seq: 4075
status: done
priority: p1
labels:
    - oauth
    - hosted
created: 2026-12-11T08:01:26.377612Z
assignee: codex-gpt6.3-astra
sprint: 966
sprint_id: 16cd67a7-21f4-58b2-961c-ffeac20579fb
sprint_title: Easy first connection, and a safe design for one-tap approval
points: 3
closed: 2026-12-24T04:17:20.123696Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T04:14:01.074608Z
---

MVP scope (2026-12-23, Sprint 966):

As written: the sign-in step names the assistant that is asking and what it will be able to do, instead of the marketing page. Hosted change, planned outside this public repository; merged to dev only.

Triage 2026-12-23: stays in 941, second. Hosted change: merge to dev, ships with the release train.

## Original text

Found 2026-12-11 during the Sprint 839 hosted-connector check: /authorize -> /cloud/signin?next=... sets cloudbox_login_next and redirects to the landing SPA, which renders the full marketing page; the owner read it as 'a mess' and did not know what to do. The flow itself works (return path kept; consent and callback succeed). Fix: when cloudbox_login_next holds an /authorize request, the landing renders a focused sign-in card naming the client (client_id metadata name) and the scopes being requested.
