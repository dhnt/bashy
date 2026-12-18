---
id: bc41aabac29a
kind: feature
title: ParseLocator reads bashy:// and bashy refer / bashy open resolve it
seq: 4768
status: todo
priority: p1
created: 2026-12-17T20:58:10.042582Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - b45997110dda
points: 5
---

ref.Parse accepts both spellings and round-trips them; bashy refer REF|PATH prints the URI and can post it in a room; bashy open URI resolves through the ref registry and does the kind's read-only default (show a room, draw a page or app, read a file, show a tool card, hand over to the outside app). The URI is never placed into a shell command; open has no side effect; errors name the fix. Verify: ref unit tests for every spelling and the contract judge. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (owner agreed; plan section "Design rules settled 2026-12-18"). This replaces "ref.Parse accepts both spellings" above:
- ParseLocator reads and prints the URI (bashy://WHERE/KIND/ID is KIND:ID@WHERE); ref.Parse and Ref do not change;
- SplitAppID accepts several checked segments and passes the whole id to COMMAND show ID --json as one argument; the test that refuses a slash in an app id is rewritten, with the reason recorded;
- bashy refer always prints the full form;
- bashy open returns the record and starts nothing; bashy open --launch hands the record's link to the outside app, declares exec and net, and checks the link against the rod's declared domains; on a files URI open delegates to sharedfiles.ParseTarget, and the three existing files parsers are left as they are;
- a registered command that provides a bridge role resolves as an app reference in addition to the refs.app_commands list (bashy/internal/agentos/refs.go).
Touches the front door: include the agent-identity judge. Order: yoke first, pushed, then the bashy pin.
