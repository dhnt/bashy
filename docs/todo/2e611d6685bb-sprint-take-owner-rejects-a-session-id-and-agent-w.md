---
id: 2e611d6685bb
kind: bug
title: sprint take --owner rejects a session id, and agent whoami cannot resolve an identity inside an agent session
seq: 5039
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:42.300743Z
---

Remote supervision retrospective (Sprint 956 story 1), supervised side: to end Sprint 950 the manager lease needed --owner; 'bashy sprint take 950 --owner claude-d485110c' (the session id the claims and board use) was refused ('owns nothing here'); 'bashy agent whoami' failed with 'authored communication: the launch belongs to a different speaker'; only the vendor:model binding name (claude-opus5.5) was accepted. The supervised session had to guess which name was its own. Wanted: the session's own identity resolves in-session, and sprint take accepts it.
