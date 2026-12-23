---
id: b45997110dda
kind: feature
title: 'bashy:// contract: the URI grammar and one assertion per case'
seq: 4767
status: done
priority: p1
created: 2026-12-17T20:58:09.618413Z
assignee: codex-gpt6.3-astra
sprint: 963
sprint_id: 9b179893-e687-5075-be6e-aa6927bd7eab
sprint_title: 'Name it, call it, find it: bashy:// references, one-request Google Meet, agents findable by name'
points: 2
closed: 2026-12-23T19:33:58.113471Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T19:33:57.521212Z
---

Contract first, a new surface: bashy/shapeware/ref-uri (CONTRACT.md and dag.md). One assertion per case:
- bashy://WHERE/KIND/ID and the short form bashy:KIND/ID round-trip through ref.Locator; ref.Parse and Ref are unchanged;
- WHERE is a person or team, never a host. An unkeyed @X means a host in ParseLocator today, so the link maps to a new keyed scope, KIND:ID@owner:WHERE; the meaning of @host is unchanged;
- the closed kind table wins; any other first segment is an app command; app/COMMAND/ID is always valid; an app id stays one segment; the prefix files- is reserved and the files form is unchanged;
- hostile input is refused with the fix: user part, query, fragment, encoded slash, dot segments, control characters;
- bashy open returns data and starts nothing; another person's reference is refused with the fix, never fetched; bashy open is a front-door verb only, so plain open in the shell still reaches the system's command.
Note the experimental tier in bashy/docs/release-roadmap-and-versioning.md. Closes when the contract and its judge exist and fail for the missing behaviour.

Plan: docs/sprint-963-master-execution-plan.md.

## Original scope (kept as a record; replaced by the text above on 2026-12-23)

Contract first. State the where-first form bashy://WHERE/APP-OR-KIND/ID, the short form bashy:APP/ID, the unchanged file form, and that it is the link spelling of the pkg/core/ref grammar (uid, slug, parent/seq, app kind). One assertion per case, including who else parses refs today and must keep working, and malformed and hostile input. Note the experimental tier in bashy/docs/release-roadmap-and-versioning.md. Closes when the contract and its judge target exist and fail for the missing behaviour. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (owner agreed; plan section "Design rules settled 2026-12-18", rules 1 to 4 and 6). The contract is a new surface, bashy/shapeware/ref-uri (CONTRACT.md and dag.md), and asserts:
- the URI is a spelling of ref.Locator: bashy://WHERE/KIND/ID is KIND:ID@WHERE and bashy:KIND/ID is KIND:ID, round trip both ways; ref.Parse and Ref are unchanged, and ref.Is and the text scanners see a URI as one token;
- an app id may have several segments, each checked as one is today, with a cap on depth and length; single-segment ids keep working; the refusal of a slash in an app id is the one recorded change of behaviour;
- WHERE is a person or a team, never a host; a name that is both is refused and the error names both (check at the hub's public card contract whether the two are already unique against each other);
- the path is always KIND/ID: the closed kind table wins, any other first segment is an app command, app/COMMAND/ID is always valid, the prefix files- is reserved;
- a short form is expanded by the surface that renders it, and a bare one in a terminal means the caller's own;
- the files form is unchanged: one shared table of cases that broker/files.go, sharedfiles/member.go and cligw/offer_files.go must all agree on, and its hostile-input rules (no user part, no query, no fragment, no encoded slash) hold for every bashy:// URI;
- open returns data and starts nothing; launch is a separate step; an open that arrives from a click in another program is confirmed by the person; a link outside the rod's declared domains is refused with the fix.
The gate assertions of story e0a54167c65d go in the same file, so one worker owns it.
