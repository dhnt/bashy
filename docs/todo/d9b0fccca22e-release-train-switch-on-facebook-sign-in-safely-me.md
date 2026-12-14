---
id: d9b0fccca22e
kind: task
title: 'Release train: switch on Facebook sign-in safely (Meta Business app, verification, deletion callback, second sign-in method)'
seq: 4412
status: todo
priority: p2
labels:
    - release
    - signin
created: 2026-12-14T17:12:36.139287Z
---

Owner discussion 2026-12-14. Facebook sign-in already exists in the hub code
(provider set: Google, GitHub, LinkedIn, Facebook, Discord, Instagram, LINE;
OAuth done directly by the hub, no third-party login service) but is not
configured in the deployment, and the privacy notice lists only Google, GitHub
and LinkedIn. Sprint 866 S866-5 added the public contract and a
fake-provider check (gateway-connect.md).

Decision: keep direct OAuth; no Auth0/Clerk-type service. Such a service still
needs our own Meta app in production, adds per-user cost, a single point of
failure and lock-in, sees every sign-in, and runs against the Independence Day
goal. Revisit only for enterprise SSO (SAML/OIDC) if customers ask; then add
that one service as a provider beside the others.

To switch Facebook on (release train item, owner go and credentials needed):
1. Meta app registered under a company Meta Business account, not a personal
   profile; a second admin; Business Verification done (needed for advanced
   access to email).
2. Request only public_profile and email (what the hub code asks today); no
   other Graph API use.
3. Data deletion callback in the hub, and Facebook listed in the privacy
   notice and privacy policy URL on the app.
4. App ID, secret and redirect URL set in the hosted deployment.
5. Every account keeps a second sign-in method (Google, GitHub, LinkedIn,
   verified links from S866-2), so a Meta restriction locks nobody out.
Live check after go-live: sign in with a real Facebook account (train
checklist, todo 76eac0ea).
