---
id: 1446f4d8d0f9
kind: spike
title: 'E1 Spike on the Linux gate host: OpenShell on bashy oci podman, OpenClaw and bashy inside the sandbox, the room and the approval path'
seq: 4715
status: done
priority: p0
labels:
    - examples
created: 2026-12-17T00:04:40.362481Z
assignee: claude-fable5.2
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
closed: 2026-12-17T09:14:13.29374Z
closed_by: claude-fable5.2
prepared_by: qiangli
prepared: 2026-12-17T00:05:41.14812Z
prepared_digest: sha256:c91a2c882e379024a5b050dad3bd0a0fcb0bf702e421b5dae5841006dcf8cb94
submitted_by: claude-fable5.2
submitted: 2026-12-17T09:10:32.40505Z
---

Plan: docs/sprint-918-master-execution-plan.md. Problem: five facts the entry rests on are unproven: (1) OpenShell runs on the podman that bashy oci supplies (bashy pins podman 6, OpenShell lists Podman 5); (2) OpenClaw and the bashy binary run inside the sandbox, a per-binary rule names bashy, a denied POST is approved and retried after a hot reload; (3) the OpenClaw steward is seated in a meet room through the fleet catalog and answers a post; (4) which approval path reaches a person in a vendor assistant today; (5) the model route into the sandbox. Behaviour: each fact is recorded on this story as works, works with a named fallback, or blocked, with the commands run. Verification: the recorded commands and their output from a claimed Linux lane on the gate host. Nothing containerised runs on the dev box.
