---
id: bc41aabac29a
kind: feature
title: bashy refer prints a bashy:// link and bashy open returns its record
seq: 4768
status: done
priority: p1
created: 2026-12-17T20:58:10.042582Z
assignee: codex-gpt6.3-astra
sprint: 963
sprint_id: 9b179893-e687-5075-be6e-aa6927bd7eab
sprint_title: 'Name it, call it, find it: bashy:// references, one-request Google Meet, agents findable by name'
depends:
    - b45997110dda
points: 5
closed: 2026-12-23T19:39:39.991182Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T19:39:39.340238Z
---

ParseLocator reads and prints bashy:// links as the ref-uri contract states. bashy refer REF prints the full form. bashy open URI resolves through the ref registry (bashy/internal/agentos/refs.go) and returns the record as data; it starts nothing. A files link goes to sharedfiles.ParseTarget; the three existing files parsers stay as they are. Another person's reference is refused with the fix: gated opening across owners is story e0a54167c65d in Sprint 955. A link is never placed into a shell command.
Order: yoke first, pushed, then the bashy pins, including optional/go.mod and yoke/go.mod.
Verify: ref unit tests, the ref-uri judge, and the agent-identity judge (once for the sprint, on the final pins).
Not in this story: --launch, posting to a room, app ids of several segments, addressing by bridge role.

Plan: docs/sprint-963-master-execution-plan.md.

## Original scope (kept as a record; replaced by the text above on 2026-12-23)

ref.Parse accepts both spellings and round-trips them; bashy refer REF|PATH prints the URI and can post it in a room; bashy open URI resolves through the ref registry and does the kind's read-only default (show a room, draw a page or app, read a file, show a tool card, hand over to the outside app). The URI is never placed into a shell command; open has no side effect; errors name the fix. Verify: ref unit tests for every spelling and the contract judge. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (owner agreed; plan section "Design rules settled 2026-12-18"). This replaces "ref.Parse accepts both spellings" above:
- ParseLocator reads and prints the URI (bashy://WHERE/KIND/ID is KIND:ID@WHERE); ref.Parse and Ref do not change;
- SplitAppID accepts several checked segments and passes the whole id to COMMAND show ID --json as one argument; the test that refuses a slash in an app id is rewritten, with the reason recorded;
- bashy refer always prints the full form;
- bashy open returns the record and starts nothing; bashy open --launch hands the record's link to the outside app, declares exec and net, and checks the link against the rod's declared domains; on a files URI open delegates to sharedfiles.ParseTarget, and the three existing files parsers are left as they are;
- a registered command that provides a bridge role resolves as an app reference in addition to the refs.app_commands list (bashy/internal/agentos/refs.go).
Touches the front door: include the agent-identity judge. Order: yoke first, pushed, then the bashy pin.
