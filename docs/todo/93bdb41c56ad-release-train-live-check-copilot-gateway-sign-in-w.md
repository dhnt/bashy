---
id: 93bdb41c56ad
kind: test
title: 'Release train live check: Copilot gateway sign-in with a real signed-in Copilot CLI'
seq: 4411
status: todo
priority: p2
labels:
    - release
    - copilot
created: 2026-12-14T17:05:05.029612Z
---

Sprint 866 S866-6 (ec06f1102bc0): Copilot and Grok seats passed the cross-owner rendezvous peer checks in the sandbox (bashy 41c8ce80). Copilot's gateway OAuth stayed UNVERIFIED because the isolated Copilot CLI 1.0.125 was signed out: a venue failure the owner waived on 2026-12-14. Verify the real gateway sign-in on the release train live checklist (train todo 76eac0ea), then update the level note in bashy/internal/agentos/connect_recipes.yaml.
