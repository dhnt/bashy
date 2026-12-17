---
id: 57f25d46f052
kind: feature
title: 'E4 Shaping: ''also watch SITE'' changes the watch list, regenerates the OpenShell policy and takes effect'
seq: 4718
status: ready
priority: p2
labels:
    - examples
created: 2026-12-17T00:04:41.632551Z
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
prepared_by: qiangli
prepared: 2026-12-17T00:05:42.922312Z
prepared_digest: sha256:cade5dd430c43c94849323e7027628c93cf1468fbc88c17907a912d34e708918
---

Plan: docs/sprint-918-master-execution-plan.md. Depends on E2. Behaviour: the example is registered as a shaped app; a plain-words wish to watch another site edits watch.yaml; its checks are the generator, the policy lint and the end-to-end check; undo restores the previous watch list and policy. Verification: bashy shape wish then bashy shape verify on the example pass, and the new host is reachable from a running sandbox while a host not on the list stays denied. Fallback: the same change through the CLI.
