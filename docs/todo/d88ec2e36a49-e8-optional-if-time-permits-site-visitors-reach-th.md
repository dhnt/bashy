---
id: d88ec2e36a49
kind: feature
title: 'E8 Optional, if time permits: site visitors reach the elf too. Owner and visitor both from Duet or Dots, and Spark if its check passes'
seq: 4723
status: wontfix
priority: p3
labels:
    - examples
created: 2026-12-17T00:23:42.440854Z
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
closed: 2026-12-17T12:07:47.402307Z
prepared_by: qiangli
prepared: 2026-12-17T00:28:23.111787Z
prepared_digest: sha256:0b283f22f4fa4299f6690c1c7fc32dd28df726403a4e490f585c324e20f707c9
---

Plan: docs/sprint-918-master-execution-plan.md. Owner direction 2026-12-16, optional: built only after E2, E6 and E7 are green and only if time remains before 2026-12-22. Tools (owner, same day): Muse is dropped, its consumer apps have no MCP route. Spark is recorded as documented but not verified live (bashy/docs/vendor-integration-status.md); it is included only if the check below passes for it, otherwise dropped with the reason. Owner and visitor use the same view in the same tools: Duet and Dots, plus Spark on that condition. There is no separate customer UI. Behaviour: one view, two seats. The owner seat sees the checks, the restart preview and the approval. A visitor or customer seat can ask whether the site is up and see its public status, and nothing else: no restart, no logs, no watch-list change, no owner data. The visitor seat has a narrower effect set, so the generated OpenShell policy and the bashy effect cap both refuse an owner action asked from it. Verification: an automated run with fake clients named for each tool, one in the owner seat and one in the visitor seat: the visitor gets the public status; a visitor restart request is refused at both layers; the owner flow still passes. Real-account runs come after, as a person's use, never as acceptance. Not built if it would put E5 at risk.

Won't fix (claude-fable5.2, 2026-12-17): Owner 12-17: skip E8, not relevant to the entry
