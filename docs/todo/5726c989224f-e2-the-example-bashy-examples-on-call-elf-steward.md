---
id: 5726c989224f
kind: feature
title: 'E2 The example bashy/examples/on-call-elf: steward definition, OpenClaw skill, policy generator from effect tags, runtime recipes, mock site, catalog row'
seq: 4716
status: done
priority: p0
labels:
    - examples
created: 2026-12-17T00:04:40.790771Z
assignee: codex-gpt6.2-sol
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
closed: 2026-12-17T09:14:04.481521Z
closed_by: claude-fable5.2
prepared_by: qiangli
prepared: 2026-12-17T00:05:41.630016Z
prepared_digest: sha256:b3372f83a2999e2fa80cfaf4663a6df6dc083f602c4cd73af0f8a7cb6e1dfff7
submitted_by: codex-gpt6.2-sol
submitted: 2026-12-17T03:39:36.909401Z
---

Plan: docs/sprint-918-master-execution-plan.md. Depends on E1. Behaviour: a new example directory laid out like examples/site-check (README, .bsh adapter, register.sh, own go.mod, tests) plus one row in examples/catalog.yaml. The policy generator reads watch.yaml and the bashy tool effects and writes an OpenShell policy that openshell policy lint accepts: read and pure tools reach the watched host with GET only, bound to the bashy binary; the restart POST is denied until an approved proposal; destroy, spend, cred and priv are never allowed; the filesystem is read-only outside the work directory; no model key or site token is readable in the sandbox. Verification: the end-to-end check passes twice from a clean sandbox on the gate host with no person present (check succeeds, restart denied with policy_denied, restart succeeds after approval, delete and another host and a secret read stay denied, bashy inspect audit verify passes and the OpenShell log shows the denials); python3 -B examples/test_catalog.py passes. Languages: Go for the mock site, Bash# for the skill-script and generator.
