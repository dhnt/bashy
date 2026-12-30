---
id: 7c74009d7754
kind: feature
title: 'S1004.1 bashy runs a yoke pack: status, update, undo, and the previous pack as fallback'
seq: 1798146276
status: done
priority: p1
labels:
    - yoke
created: 2026-12-29T22:01:03.263708Z
assignee: codex-gpt6.3-astra
sprint: 1004
sprint_id: 2573b450-7b7d-5bf3-892e-d3b35867f326
sprint_title: 'Yoke pack: new yoke features reach a computer without a new bashy'
closed: 2026-12-30T05:09:23.044129Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-30T04:48:43.741244Z
---

Plan: docs/plan-yoke-pack.md, story 1, rules 1 to 8, and its prior art. Contract first (shapeware/yoke-pack), then code; extend the fleet updater. Done when its judge and the agent-identity judge pass, and a damaged, too new, too old, name-stealing and half-written pack each leave the old one working. Includes the list of commands that stay built in, the bare minimum, each with its reason, and a test that guards it. Report the added start time. Starts after rc.64 is out.

Prior-art check of the interface number at the official documents (Gita, 2026-12-29):
- Terraform has separate protocol versions for the CLI and its plugins (https://developer.hashicorp.com/terraform/plugin/terraform-plugin-protocol).
- Protocol 5 requires CLI 0.12 or newer, protocol 6 requires 1.0 or newer.
- go-plugin checks an unsigned integer in HandshakeConfig (https://pkg.go.dev/github.com/hashicorp/go-plugin#HandshakeConfig).
- VersionedPlugins can agree on a shared version; the default handshake requires an exact match.
- Taken: a separate integer. That it names the lowest interface needed is our own rule; it is raised for breaking changes.
