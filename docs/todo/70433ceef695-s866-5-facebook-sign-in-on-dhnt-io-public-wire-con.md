---
id: 70433ceef695
kind: feature
title: 'S866-5 Facebook sign-in on dhnt.io: public wire contract and fake-provider check'
seq: 4397
status: done
priority: p2
labels:
    - social
created: 2026-12-14T15:54:46.687188Z
assignee: codex-93437d7a
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
closed: 2026-12-14T16:41:11.380801Z
closed_by: claude-opus5.5
---

Spec: docs/research-social-agentic-experience.md.
Owner, 2026-12-14: add Facebook sign-in so dhnt.io covers Google, Facebook, LinkedIn and GitHub.
Problem: the sign-in providers live in the hosted plane, outside this public workspace. Which of the four exist today is not known from here.
Behavior: first step confirms which providers exist. This story holds the public wire contract for sign-in with a provider (docs/gateway-connect.md) and the client-side check. The hosted build is tracked in the hosted plane's own store and ships on the coordinated release train; it is not deployed per sprint. A sign-in with a provider yields the proof S866-2 uses.
Verification: sandbox e2e with a fake provider standing in for Facebook: sign-in completes, the account links, the link shows verified on the card. Real-account check is a release train item after go-live, not sprint acceptance.
Amended 2026-12-14 (owner): the agentic tools are the interface. Sign-in is started from the person's assistant, which hands the person the provider's own consent step and picks the result up afterwards; the person confirms identity and nothing else. No dhnt page is added for a person to operate beyond that consent step.
