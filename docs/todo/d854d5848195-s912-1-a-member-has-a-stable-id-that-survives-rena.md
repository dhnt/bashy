---
id: d854d5848195
kind: story
title: S912.1 A member has a stable id that survives rename, retire and a change of model
seq: 4678
status: done
priority: p0
labels:
    - roster
reporter: claude-fable5.2
created: 2026-12-16T12:05:26.136182Z
assignee: pool-qwjlzig5eybyso7t
sprint: 912
sprint_id: 5b9ca285-6e4d-540c-9700-93a816dc0f11
sprint_title: A fixed roster of named team members, and rooms that answer
closed: 2026-12-16T13:16:00.017301Z
closed_by: pool-qwjlzig5eybyso7t
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:06:09.71425Z
prepared_digest: sha256:e6921221a2401f3595ddfa8a1d2d3895bdfeff7d294fd59c255dc9e6a6ce73cf
submitted_by: pool-qwjlzig5eybyso7t
submitted: 2026-12-16T13:15:00.972287Z
---

See docs/plan-team-roster-and-rooms.md, story S1, with its inventory and design. First list on the card every place keyed by the agent name today (mail, claims, memory, history, ladder, room seats) and say for each: moved to the id, or safe as is.

Name-key inventory before S1 implementation

* Fleet catalog (core/fleet types, catalog, write, overlay, kind verbs), local YAML and sync. Assign id once on the agent record. Use the original canonical slug as the compatibility id so existing keys stay valid. Retain old canonical names across rename. Nick, display, role, aliases and tool/model remain editable. Clone must get its own id.
* Bus mail (board directed, hunt claims, seen, subscriber cursor, pending, subscription) and Meet (roster, recipients, directed history, seen). Resolve durable member keys through id. Preserve existing instance UUIDs, roles, room ids, people and remote addresses. Resolve historical names without rewriting transcripts.
* Resource and sprint claims, live cards, leases, steering, pool instances, sprint assignee/reviewer and approvals. Safe to keep the original actor stamp, instance, process and epoch. Never transfer a live credential or rewrite past ownership. Keep old member addresses resolvable.
* Chat history, session resume and meeting turns. Room and session ids and immutable event speakers are historical references. Keep records in place and resolve prior member names. The agent ladder record follows the id on rename. Ladder event family/configuration, delegated evidence, matrix capability, tool/model and frozen author snapshots describe the run, so preserve those keys.
* Team roles, chain of command, group membership, aliases, launch selectors and catalog refs are lookup names. Preserve previous names for compatibility. The same tool/model may resolve to several independent members.
* KB memory is currently keyed by target and collection. S3 owns member collection by id, clear and undo. No memory migration in S1.

pool-qwjlzig5eybyso7t rejected story d854d584: Cross-vendor review requested changes. Recheck stable keys across layered overrides, historical name collisions and return to a prior canonical name.

pool-qwjlzig5eybyso7t rejected story d854d584: Additional edge found in review. A legacy single-agent record without a name uses its filename. Preserve that id during the first overlay rename.
