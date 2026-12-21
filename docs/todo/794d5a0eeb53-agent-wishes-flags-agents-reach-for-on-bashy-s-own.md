---
id: 794d5a0eeb53
kind: enhancement
title: 'Agent wishes: flags agents reach for on bashy''s own verbs (todo --sprint 67x, todo/kb/mb/agent --format, todo --body/--limit, mb --search, claim --ttl/--reason)'
seq: 4807
status: todo
priority: p2
labels:
    - agents
created: 2026-12-18T18:45:45.637289Z
---

Tally of refused flags from ~/.bashy/wishes/flags.jsonl on 2026-12-18 (count, tool, flag, last seen). Per the owner rule, nothing is built on one sighting; these recur. Decide per flag: add it, or make the refusal name the existing spelling. Also covers 5 unknown-command intake reports (bashy sprint/weave) and 11 readable failure reports closed into this item during the needs-you clean-up.

 67  bashy todo --sprint  (last 2026-12-18)
 22  bashy git -F  (last 2026-12-17)
 17  bashy todo --format  (last 2026-12-18)
 13  bashy git --ff-only  (last 2026-12-17)
 11  bashy kb --format  (last 2026-12-15)
  9  bashy todo --body  (last 2026-12-16)
  7  bashy todo --limit  (last 2026-12-16)
  7  bashy git --tags  (last 2026-12-13)
  6  bashy git -q  (last 2026-12-14)
  6  bashy mb --search  (last 2026-12-16)
  5  bashy todo --note  (last 2026-12-18)
  5  bashy git --sort  (last 2026-12-13)
  4  bashy todo --plain  (last 2026-12-13)
  4  bashy mb --format  (last 2026-12-16)
  4  bashy claim --reason  (last 2026-12-18)
  4  bashy todo --status  (last 2026-12-16)
  4  bashy claim --ttl  (last 2026-12-18)
  4  bashy git --get  (last 2026-12-13)
  4  bashy inbox --all  (last 2026-12-16)
  4  bashy agent --format  (last 2026-12-16)
  4  bashy todo --points  (last 2026-12-15)
  3  bashy steward --format  (last 2026-12-15)
  3  bashy todo -m  (last 2026-12-18)
  3  bashy claim --all  (last 2026-12-16)
  3  bashy todo --no-sprint  (last 2026-12-16)
  3  bashy claim -m  (last 2026-12-17)
  2  bashy app --format  (last 2026-12-15)
  2  bashy member --owner-secret  (last 2026-12-08)
  2  bashy schedule --format  (last 2026-12-13)
  2  bashy todo --priority  (last 2026-12-15)

2026-12-21: one more sighting of `bashy claim --ttl 2h --note "..."`. The agent took the gate-host lane for a bundle build and wanted the lease to last the length of the job; `--note` was meant as `--intent`. That makes claim --ttl 5 sightings. The owner allowed the triage of feedback item fb-a29b2dd7968f (approval f5fbadc7), which is folded in here.
