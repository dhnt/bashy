---
id: 6d825976ca8f
kind: bug
title: Contain has no per-lease vendor-only egress mode that combines with --dir, on any OS
seq: 4603
status: todo
priority: p1
labels:
    - remote-worker
reporter: instance/02652f27-d034-46fd-858a-dec8daf24a57
created: 2026-12-16T02:24:04.537069Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
parent: 41840344ad57
depth: 1
---

Gap from 41840344ad57 (Codex review 12-16, steward rule: enforce the trusted vendor process's vendor-only network independently of vendor flags). bashy contain rejects --net model with --dir (bashy internal/agentos/contain.go), and --net model allows the model door, every registry API-model endpoint and BASHY_CONTAIN_ALLOW_HOST (contain_egress.go), so it is broader than one vendor; it is also macOS-native only and fails closed (125) elsewhere. Needed: a per-lease egress mode, combinable with --dir, that admits only the selected tool's declared vendor endpoints, on macOS, Linux and Windows (Windows transport per 771404e3157b). Until then, subscription leases stay refused with the fix named.
