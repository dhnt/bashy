---
id: d88ec2e36a49
kind: feature
title: 'E8 Optional, if time permits: site visitors reach the elf too. Owner from Duet or Dots; visitor or customer from Duet, Dots, Muse or Spark'
seq: 4723
status: ready
priority: p3
labels:
    - examples
created: 2026-12-17T00:23:42.440854Z
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
prepared_by: qiangli
prepared: 2026-12-17T00:23:42.877316Z
prepared_digest: sha256:4a8fc9917b8388ff1b3ab91d2b47e37e3b4d60140efc0eeb5ca1f24e04475016
---

Plan: docs/sprint-918-master-execution-plan.md. Owner direction 2026-12-16, optional: built only after E2, E6 and E7 are green and only if time remains before 2026-12-22. Behaviour: the same elf is shaped for two facets. The site owner (tested from Duet and Dots) sees the checks, the restart preview and the approval. A site visitor or customer (tested from Duet, Dots, Muse and Spark) can ask whether the site is up and see its public status, and nothing else: no restart, no logs, no watch-list change, no owner data. The visitor facet has its own narrower effect set, so the generated OpenShell policy and the bashy effect cap both refuse an owner action asked from a visitor seat. Verification: an automated run with fake clients named for each vendor tool, one in the owner seat and one in the visitor seat: the visitor gets the public status; a visitor restart request is refused at both layers; the owner flow still passes. Real-account runs come after, as a person's use, never as acceptance. Not built if it would put E5 at risk.
